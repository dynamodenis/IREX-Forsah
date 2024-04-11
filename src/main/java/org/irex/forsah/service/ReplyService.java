package org.irex.forsah.service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Question;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.ReplyAttachment;
import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyAttachmentRepository;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.gaul.modernizer_maven_annotations.SuppressModernizer;

import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.regex.Matcher;

import org.irex.forsah.service.dto.KoboAttachmentDTO;
import org.irex.forsah.service.dto.ReplyFromKoboDTO;
import org.irex.forsah.service.dto.ResponseDTO;
import org.irex.forsah.service.dto.SurveyFromKoboDTO;

/**
 * Service for sending emails asynchronously.
 * <p>
 * We use the {@link Async} annotation to send emails asynchronously.
 */
@Service
public class ReplyService {

    private final Logger log = LoggerFactory.getLogger(ReplyService.class);


    private final ReplyRepository replyRepository;
    private final ReplyDetailsRepository replyDetailsRepository;
    private final ReplyAttachmentRepository replyAttachmentRepository;
    private final SurveyService surveyService;
    private final QuestionRepository questionRepository;
    private final SurveyToDoRepository surveyToDoRepository;
    private final UserRepository userRepository;
    private final InstitutionRepository institutionRepository;

    public ReplyService(SurveyService surveyService,
                        QuestionRepository questionRepository,
                        ReplyRepository replyRepository,
                        ReplyDetailsRepository replyDetailsRepository,
                        ReplyAttachmentRepository replyAttachmentRepository,
                        SurveyToDoRepository surveyToDoRepository,
                        UserRepository userRepository,
                        InstitutionRepository institutionRepository) {
        this.surveyService = surveyService;
        this.questionRepository = questionRepository;
        this.replyRepository = replyRepository;
        this.replyDetailsRepository = replyDetailsRepository;
        this.replyAttachmentRepository = replyAttachmentRepository;
        this.surveyToDoRepository = surveyToDoRepository;
        this.userRepository = userRepository;
        this.institutionRepository = institutionRepository;
    }

    //public ReplyService() {}

    @SuppressWarnings("rawtypes")
    private ReplyFromKoboDTO processJsonFromKobo(Map<String, Object> jsonRequest) {
        ReplyFromKoboDTO replyFromKoboDto = new ReplyFromKoboDTO();        
        List<KoboAttachmentDTO> attachmentDTOs = new ArrayList();
        List<Map<String, String>> calculatedFields = new ArrayList();
        List<Map<String, String>> replies = new ArrayList();
        boolean ignore;

        String regexCalculatedFields = "^[CT]\\d{1,5}$"; // <-- Calculated fields with the format CXXXXX or TXXXXX
        Pattern patternCalculatedFields = Pattern.compile(regexCalculatedFields);
        Matcher matcher;

        try {
            for (Map.Entry<String, Object> entry : jsonRequest.entrySet()) {
                String key = entry.getKey();
                Object value = entry.getValue();

                if ("_xform_id_string".equals(key)) { // <-- Form/Survey indetifier
                    replyFromKoboDto.setSurveyId((String) value);
                } else if ("__version__".equals(key)) { // <-- Version of the form
                    replyFromKoboDto.setSurveyVersion((String) value);
                } else if (SurveyToDoService.KOBO_PARAM_LOCATOR_ID.equals(key)) { // <-- Locator Id
                    replyFromKoboDto.setLocatorId(Integer.parseInt((String) value) );
                } else if (SurveyToDoService.KOBO_PARAM_TODO_ID.equals(key)) { // <-- SurveyToDo Id
                    replyFromKoboDto.setTodoId(Long.parseLong((String) value));
                } else if (SurveyToDoService.KOBO_PARAM_USER.equals(key)) { // <-- Application user
                    replyFromKoboDto.setUserId(Long.parseLong((String) value));
                } else if ("_attachments".equals(key)) { // <-- Attachments
                    List<Map<String, Object>> attachments = (List<Map<String, Object>>) value;

                    for (Map<String, Object> attachment : attachments) {
                        String filename = (String) attachment.get("filename");
                        String downloadUrl = (String) attachment.get("download_url");

                        KoboAttachmentDTO attachmentDTO = new KoboAttachmentDTO(filename, downloadUrl);
                        attachmentDTOs.add(attachmentDTO);
                    }

                    replyFromKoboDto.setAttachments(attachmentDTOs);
                } else {
                    //region Calculated fields
                    matcher = patternCalculatedFields.matcher(key);
                    if (matcher.matches()) {
                        Map<String, String> field = Map.of(key, (String) value);
                        calculatedFields.add(field);
                    }
                    //endregion

                    //region Fields
                    else if (key.indexOf("/") > 0) {
                        ignore = shouldIgnoreField(key);
                        if (!ignore && value instanceof String) {
                            Map<String, String> field = Map.of(key, (String) value);
                            replies.add(field);
                        }
                    }
                    //endregion
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        replyFromKoboDto.setCalculatedFields(calculatedFields);
        replyFromKoboDto.setReplies(replies);
        return replyFromKoboDto;
    }

    private static boolean shouldIgnoreField(String keyField) {
        List<String> fieldsToIngnore = Arrays.asList("meta/instanceID", "formhub/uuid");
        for (String ignoreItem : fieldsToIngnore) {
            if (ignoreItem.equals(keyField)) {
                return true;
            }
        }
        return false;
    }


    @Transactional(rollbackFor = Exception.class)
    @SuppressModernizer
    public ResponseDTO saveNewReplyFromKobo(Map<String, Object> pJsonRequest) {
        ResponseDTO response;
        SurveyFromKoboDTO surveyStructure = null;
        ReplyFromKoboDTO replyFromKoboDTO = processJsonFromKobo(pJsonRequest);
        Optional<Survey> optionalSurvey = surveyService.getByIdCode(replyFromKoboDTO.getSurveyId());
        Survey survey;

        if (!replyFromKoboDTO.hasSurveyId()) {
            response = new ResponseDTO("Survey ID is required", null, true);
            return response;
        }

        SurveyToDo surveyToDo = surveyToDoRepository.findById(replyFromKoboDTO.getTodoId()).orElse(null);
        User userSubmitter = userRepository.findById(replyFromKoboDTO.getUserId()).orElse(null);
        Institution institution = institutionRepository.findById(surveyToDo.getInstitution().getId()).orElse(null);
      
        //region Survey
        if (optionalSurvey.isEmpty()) {
            surveyStructure = surveyService.getSurveyFromKobo(replyFromKoboDTO.getSurveyId(), replyFromKoboDTO.getSurveyVersion());
            survey = surveyService.saveNewSurvey(surveyStructure);
        } else {
            survey = optionalSurvey.get();
            Optional<SurveyVersion> srvVersion = surveyService.getSurveyVersionByVersion(replyFromKoboDTO.getSurveyVersion());
            if (srvVersion.isEmpty()) {
                if (surveyStructure == null) {
                    surveyStructure = surveyService.getSurveyFromKobo(replyFromKoboDTO.getSurveyId(), replyFromKoboDTO.getSurveyVersion());
                    surveyService.saveNewVersion(surveyStructure, survey);
                }
            }
        }
        //endregion

        
        //region Reply
        Reply reply = new Reply();
        reply.setDate(LocalDate.now());
        reply.setSurvey(survey);
        reply.setSubmitterUser(userSubmitter);
        reply.setLocatorId(replyFromKoboDTO.getLocatorId());
        reply.setInstitution(institution);

        try {
            reply = replyRepository.save(reply);
        } catch (Exception e) {
            response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
            return response;
        }
        //endregion

        //region Reply Details
        List<Question> questionsDB = questionRepository.findBySurveyId(survey.getId());
        Set<Map.Entry<String, Question>> xpathQuestionSet = questionsDB.stream()
                                                                .map(question -> Map.entry(question.getKoboXPath(), question))
                                                                .collect(Collectors.toSet());
        // Text replies
        for (Map<String, String> replyMap : replyFromKoboDTO.getReplies()) {
            for (Map.Entry<String, String> entry : replyMap.entrySet()) {
                String questionXPath = entry.getKey();
                String replyValue = entry.getValue();

                Optional<Map.Entry<String, Question>> pairOptional = xpathQuestionSet.stream()
                                                                    .filter(entryOptional -> entryOptional.getKey().equals(questionXPath))
                                                                    .findFirst();

                Question questionDB = pairOptional.map(Map.Entry::getValue).orElse(null);

                ReplyDetails replyDetails = new ReplyDetails();
                replyDetails.setReply(reply);
                replyDetails.setQuestion(questionDB);
                replyDetails.setReplyTxt(replyValue);
                replyDetails.setQuestionXPath(questionXPath);

                try {
                    replyDetails = replyDetailsRepository.save(replyDetails);
                } catch (Exception e) {
                    response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
                    return response;
                }
            } 
        }

        // Calculated fields
        for (Map<String, String> replyMap : replyFromKoboDTO.getCalculatedFields()) {
            for (Map.Entry<String, String> entry : replyMap.entrySet()) {
                String questionXPath = entry.getKey();
                String replyValue = entry.getValue();

                Optional<Map.Entry<String, Question>> pairOptional = xpathQuestionSet.stream()
                                                                    .filter(entryOptional -> entryOptional.getKey().equals(questionXPath))
                                                                    .findFirst();

                Question questionDB = pairOptional.map(Map.Entry::getValue).orElse(null);

                ReplyDetails replyDetails = new ReplyDetails();
                replyDetails.setReply(reply);
                replyDetails.setQuestion(questionDB);
                replyDetails.setReplyTxt(replyValue);
                replyDetails.setQuestionXPath(questionXPath);

                try {
                    replyDetails = replyDetailsRepository.save(replyDetails);
                } catch (Exception e) {
                    response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
                    return response;
                }
            } 
        }

        //Attachments
        for (KoboAttachmentDTO attachmentDTO : replyFromKoboDTO.getAttachments()) {
            ReplyAttachment replyAttachment = new ReplyAttachment();
            replyAttachment.setReply(reply);
            replyAttachment.setFileName(attachmentDTO.getName());
            replyAttachment.setUrl(attachmentDTO.getUrlDownload());

            try {
                replyAttachmentRepository.save(replyAttachment);
            } catch (Exception e) {
                response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
                return response;
            }
        }        
        //enregion


        //region SurveyToDo
        surveyToDo.setStatus(SurveyToDoStatusConstants.ANSWERED);
        surveyToDo.setReply(reply);

        try {
            surveyToDo = surveyToDoRepository.save(surveyToDo);
        } catch (Exception e) {
            response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
            return response;
        }
        //endregion

        response = new ResponseDTO("Successfully", replyFromKoboDTO);
        return response;
    }



}
