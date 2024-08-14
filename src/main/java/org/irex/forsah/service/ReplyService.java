package org.irex.forsah.service;

import java.io.InputStream;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import java.util.Set;

import org.irex.forsah.constants.ReplyTypeTempLinkConstants;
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
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.fasterxml.jackson.databind.ObjectMapper;

import org.gaul.modernizer_maven_annotations.SuppressModernizer;
import org.springframework.beans.factory.annotation.Value;

import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.regex.Matcher;

import org.irex.forsah.service.dto.KoboAttachmentDTO;
import org.irex.forsah.service.dto.KoboQuestionStructureDTO;
import org.irex.forsah.service.dto.KoboReplyTempLinkDTO;
import org.irex.forsah.service.dto.KoboSurveyDeploymentDataDTO;
import org.irex.forsah.service.dto.RESTServResponseDTO;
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

    private final ReplyRepository replyRepository;
    private final ReplyDetailsRepository replyDetailsRepository;
    private final ReplyAttachmentRepository replyAttachmentRepository;
    private final SurveyService surveyService;
    private final QuestionRepository questionRepository;
    private final SurveyToDoRepository surveyToDoRepository;
    private final UserRepository userRepository;
    private final InstitutionRepository institutionRepository;
    private final String koboBaseUrl;
    private final String koboToken;
    private final SyncConfigurationService syncConfigurationService;

    public ReplyService(SurveyService surveyService,
                        QuestionRepository questionRepository,
                        ReplyRepository replyRepository,
                        ReplyDetailsRepository replyDetailsRepository,
                        ReplyAttachmentRepository replyAttachmentRepository,
                        SurveyToDoRepository surveyToDoRepository,
                        UserRepository userRepository,
                        InstitutionRepository institutionRepository,
                        @Value("${kobo.base-url}") String pKoboBaseUrl,
                        @Value("${kobo.token-super-admin}") String pKoboToken,
                        SyncConfigurationService syncConfigurationService) {
        this.surveyService = surveyService;
        this.questionRepository = questionRepository;
        this.replyRepository = replyRepository;
        this.replyDetailsRepository = replyDetailsRepository;
        this.replyAttachmentRepository = replyAttachmentRepository;
        this.surveyToDoRepository = surveyToDoRepository;
        this.userRepository = userRepository;
        this.institutionRepository = institutionRepository;
        koboBaseUrl = pKoboBaseUrl;
        koboToken = pKoboToken;
        this.syncConfigurationService = syncConfigurationService;
    }

    private long totalRepliesInDB = 0;
    private long totalRepliesFromKobo = 0;
    private long totalNewRepliesSaved = 0;
    private long totalRepliesOmited = 0;
    private long totalRepliesWithError = 0;
    private long totalRepliesAlreadyExists = 0;
    private long totalRepliesUpdated = 0;
    private List<String> errors = new ArrayList<>();

    //public ReplyService() {}

    @SuppressWarnings({"rawtypes", "unchecked"})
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

            //#region Attachments (part of information)
            if (jsonRequest.containsKey("_attachments")) {
                Object attachmentsObject = jsonRequest.get("_attachments");
                List<Map<String, Object>> attachments = (List<Map<String, Object>>) attachmentsObject;

                for (Map<String, Object> attachment : attachments) {
                    String downloadUrl = (String) attachment.get("download_url");

                    String filename = (String) attachment.get("filename");
                    String[] filenameParts = filename.split("/");
                    filename = filenameParts[filenameParts.length - 1];
                    filename = filename.replace("_", " ");

                    KoboAttachmentDTO attachmentDTO = new KoboAttachmentDTO(filename, downloadUrl);
                    attachmentDTOs.add(attachmentDTO);
                }
            }
            //#endregion

            for (Map.Entry<String, Object> entry : jsonRequest.entrySet()) {
                String key = entry.getKey();
                Object value = entry.getValue();

                if ("_id".equals(key)) { // <-- Response indetifier
                    replyFromKoboDto.setKoboIdResponse(((Integer) value).longValue());
                } else if ("_uuid".equals(key)) { // <-- Responde indentifer in string format (It changes when the response is edited)
                    replyFromKoboDto.setKoboIdStrResponse((String) value);
                } else if ("_xform_id_string".equals(key)) { // <-- Form/Survey indetifier
                    replyFromKoboDto.setSurveyId((String) value);
                } else if ("__version__".equals(key)) { // <-- Version of the form
                    replyFromKoboDto.setSurveyVersion((String) value);
                } else if (SurveyToDoService.KOBO_PARAM_LOCATOR_ID.equals(key)) { // <-- Locator Id
                    replyFromKoboDto.setLocatorId(Integer.parseInt((String) value) );
                } else if (SurveyToDoService.KOBO_PARAM_TODO_ID.equals(key)) { // <-- SurveyToDo Id
                    replyFromKoboDto.setTodoId(Long.parseLong((String) value));
                } else if (SurveyToDoService.KOBO_PARAM_USER.equals(key)) { // <-- Application user
                    replyFromKoboDto.setUserId(Long.parseLong((String) value));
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
                        if (ignore == false) {
                            if (value instanceof String) {
                                Map<String, String> field = Map.of(key, (String) value);
                                replies.add(field);
                            } else if (value instanceof List) {
                                List<Map<String, Object>> valueList = (List<Map<String, Object>>) value;
                                for (Map<String, Object> subMap : valueList) {
                                    for (Map.Entry<String, Object> subEntry : subMap.entrySet()) {
                                        String subKey = subEntry.getKey();
                                        Object subValue = subEntry.getValue();

                                        if (subKey.indexOf("evidences") > 0 && subValue instanceof String) {
                                            String filenameAux = (String) subValue;
                                            filenameAux = filenameAux.replace("_", " ");

                                            for (KoboAttachmentDTO attachmentDTO : attachmentDTOs) {
                                                if (attachmentDTO.getName().equals(filenameAux)) {
                                                    attachmentDTO.setQuestionXPath(subKey);
                                                    attachmentDTO.setName((String) subValue);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    //endregion
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        replyFromKoboDto.setAttachments(attachmentDTOs);
        replyFromKoboDto.setCalculatedFields(calculatedFields);
        replyFromKoboDto.setReplies(replies);
        return replyFromKoboDto;
    }

    private static boolean shouldIgnoreField(String keyField) {
        List<String> fieldsToIngnore = Arrays.asList("meta/instanceID", "formhub/uuid", "meta/rootUuid", "meta/deprecatedID");
        for (String ignoreItem : fieldsToIngnore) {
            if (ignoreItem.equals(keyField)) {
                return true;
            }
        }
        return false;
    }


    @Scheduled(initialDelay = 15 * 1000, fixedRate = 2 * 60 * 1000)
    public void syncAllReplies() {

        // Check if the process is running
        if (!syncConfigurationService.isRunning_RepliesSyncStatus()) {
            System.out.println("");
            System.out.println("");
            System.out.println("");
            System.out.println("*********************************************************");
            System.out.println("************** REPLIES SYNC IS NOT RUNNING **************");
            System.out.println("*********************************************************");
            System.out.println("");
            System.out.println("");
            System.out.println("");
            return;
        }

        String path = "assets/{formId}/data.json";
        List<Survey> listAllSurveys = surveyService.getAllSurveys();

        totalRepliesInDB = 0;
        totalRepliesFromKobo = 0;
        totalNewRepliesSaved = 0;
        totalRepliesOmited = 0;
        totalRepliesWithError = 0;
        totalRepliesAlreadyExists = 0;
        totalRepliesUpdated = 0;
        errors = new ArrayList<>();

        System.out.println("");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("************** START SYNC REPLIES PROCESS **************");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("");

        for (Survey survey : listAllSurveys) {
            String newPath = path.replace("{formId}", survey.getIdCode());

            System.out.println("");
            System.out.println("");
            System.out.println("********************************************************");
            System.out.println("************** SURVEY: '" + survey.getName() + "' **************");
            System.out.println("********************************************************");
            System.out.println("");

            try {
                String url = koboBaseUrl + newPath;
                String tokenValue = "Token " + koboToken;
                RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);

                if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                    InputStream inputStream = responseDTO.getResponse();
                    ObjectMapper objectMapper = new ObjectMapper();
                    Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

                    checkReplies(jsonMap, survey.getId());
                } else {
                    // TODO: Manage error code
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        if (totalNewRepliesSaved > 0 || totalRepliesUpdated > 0) {
            ServerSentEventService.sendKoboResponseReceived("Replies updated: " + totalRepliesUpdated + " | Replies saved: " + totalNewRepliesSaved);
        }

        System.out.println("");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("*************** END SYNC REPLIES PROCESS ***************");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("*********** Replies in DB: " + totalRepliesInDB + " ***************************");
        System.out.println("*********** Replies from Kobo: " + totalRepliesFromKobo + " *********************");
        System.out.println("*********** Replies omited: " + totalRepliesOmited + " *************************");
        System.out.println("*********** Replies with error: " + totalRepliesWithError + " *********************");
        System.out.println("*********** Replies found in DB: " + totalRepliesAlreadyExists + " *********************");
        System.out.println("*********** New Replies SAVED: " + totalNewRepliesSaved + " ***********************");
        System.out.println("*********** Replies UPDATED: " + totalRepliesUpdated + " *************************");
        System.out.println("********************************************************");
        System.out.println("********************************************************");
        System.out.println("");

        if (errors.size() > 0) {
            System.out.println("********************************************************");
            System.out.println("*************** ERRORS FOUND ***************************");
            System.out.println("********************************************************");
            for (String error : errors) {
                System.out.println(error);
            }
            System.out.println("********************************************************");
            System.out.println("");
        }
    }


    private void checkReplies(Map<String, Object> pJsonReplies, Long pSurveyId) {
        ResponseDTO response;
        long repliesInDB = replyRepository.countBySurveyId(pSurveyId);
        totalRepliesInDB += repliesInDB;

        if (pJsonReplies.containsKey("count")) {
            long repliesInKobo = ((Integer) pJsonReplies.get("count")).longValue();
            totalRepliesFromKobo += repliesInKobo;

            List<Reply> repliesDB = replyRepository.allBySurveyId(pSurveyId);

            Object resultsObj = pJsonReplies.get("results");
            List<Map<String, Object>> results = (List<Map<String, Object>>) resultsObj;

            Set<Long> koboReplyIdsDB = repliesDB.stream()
                                .map(Reply::getKoboIdResponse)
                                .collect(Collectors.toSet());

            Set<String> koboReplyIdsStrDB = repliesDB.stream()
                                .map(Reply::getKoboIdStrResponse)
                                .collect(Collectors.toSet());

            for (Map<String, Object> koboReply : results) {
                long koboReplyId = ((Integer) koboReply.get("_id")).longValue();

                System.out.println("");
                System.out.println("Kobo Reply ID: #" + koboReplyId);

                if (koboReplyIdsDB.contains(koboReplyId) == false) {
                    Integer locatorId = (koboReply.containsKey(SurveyToDoService.KOBO_PARAM_LOCATOR_ID)) ?
                        Integer.parseInt((String) koboReply.get(SurveyToDoService.KOBO_PARAM_LOCATOR_ID)) : null;

                    Long todoId = (koboReply.containsKey(SurveyToDoService.KOBO_PARAM_TODO_ID)) ?
                        Long.parseLong((String) koboReply.get(SurveyToDoService.KOBO_PARAM_TODO_ID)) : null;

                    Long userId = (koboReply.containsKey(SurveyToDoService.KOBO_PARAM_USER)) ?
                        Long.parseLong((String) koboReply.get(SurveyToDoService.KOBO_PARAM_USER)) : null;

                    if (locatorId != null && todoId != null && userId != null) {
                        response = saveReplyFromKobo(koboReply, true);
                        if (response.getIsError() == false) {
                            System.out.println("Reply saved successfully!");
                            totalNewRepliesSaved++;
                        } else {
                            errors.add("Kobo IdReply #" + koboReplyId + " | Error: " + response.getMessage());
                        }
                    } else {
                        System.out.println("Omited ->  LocatorId, TodoId and UserId are required");
                        totalRepliesOmited++;
                    }
                } else {
                    System.out.println("*** Already exists in DB ***");
                    totalRepliesAlreadyExists++;

                    String koboIdString = koboReply.get("_uuid").toString();
                    if (koboReplyIdsStrDB.contains(koboIdString) == false) {
                        // If the _uuid of the response has changed, it means that it has been updated and we must fetch and save that update.
                        response = saveReplyFromKobo(koboReply, false);
                        if (response.getIsError() == false) {
                            System.out.println("Reply updated successfully!");
                            totalRepliesUpdated++;
                        }
                    }
                }
            }

        }
    }


    @Transactional(rollbackFor = Exception.class)
    @SuppressModernizer
    public ResponseDTO saveNewReplyFromKobo(Map<String, Object> pJsonRequest) {
        return saveReplyFromKobo(pJsonRequest, true);
    }

    @Transactional(rollbackFor = Exception.class)
    @SuppressModernizer
    public ResponseDTO saveReplyFromKobo(Map<String, Object> pJsonRequest, Boolean pIsNew) {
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
        if (surveyToDo == null) {
            totalRepliesWithError++;
            response = new ResponseDTO("SurveyToDo ID is required", null, true);
            return response;
        }

        //region Survey
        if (optionalSurvey.isEmpty()) {
            surveyStructure = surveyService.getSurveyFromKobo(replyFromKoboDTO.getSurveyId(), replyFromKoboDTO.getSurveyVersion());

            KoboSurveyDeploymentDataDTO deploymentDataDTO = surveyService.getSurveyDeploymentData(replyFromKoboDTO.getSurveyId(), surveyStructure);
            List<KoboQuestionStructureDTO> attachmentsStructure = deploymentDataDTO != null ? deploymentDataDTO.getAttachments() : null;

            survey = surveyService.saveNewSurvey(surveyStructure, attachmentsStructure);
            if (survey == null) {
                totalRepliesWithError++;
                response = new ResponseDTO("An error has occurred on surveyService.saveNewSurvey() method ", null, true);
                return response;
            }
        } else {
            survey = optionalSurvey.get();
            Optional<SurveyVersion> srvVersion = surveyService.getSurveyVersionByVersion(replyFromKoboDTO.getSurveyVersion());
            if (srvVersion.isEmpty()) {
                if (surveyStructure == null) {
                    surveyStructure = surveyService.getSurveyFromKobo(replyFromKoboDTO.getSurveyId(), replyFromKoboDTO.getSurveyVersion());
                    KoboSurveyDeploymentDataDTO deploymentDataDTO = surveyService.getSurveyDeploymentData(replyFromKoboDTO.getSurveyId(), surveyStructure);
                    List<KoboQuestionStructureDTO> attachmentsStructure = deploymentDataDTO != null ? deploymentDataDTO.getAttachments() : null;
                    surveyService.saveNewVersion(surveyStructure, survey, attachmentsStructure);
                }
            }
        }
        //endregion


        //region Reply
        Reply reply = new Reply();
        User userSubmitter = userRepository.findById(replyFromKoboDTO.getUserId()).orElse(null);
        if (pIsNew) {
            Institution institution = institutionRepository.findById(surveyToDo.getInstitution().getId()).orElse(null);
            reply.setInstitution(institution);
            reply.setLocatorId(replyFromKoboDTO.getLocatorId());
            reply.setSurvey(survey);
            reply.setKoboIdResponse(replyFromKoboDTO.getKoboIdResponse());
        } else {
            Long koboIdResponse = replyFromKoboDTO.getKoboIdResponse();
            reply = replyRepository.findByKoboIdResponse(koboIdResponse);
            if (reply == null) {
                totalRepliesWithError++;
                response = new ResponseDTO("Reply not found in DB", null, true);
                return response;
            }
        }

        reply.setDate(LocalDate.now());
        reply.setSubmitterUser(userSubmitter);
        reply.setKoboIdStrResponse(replyFromKoboDTO.getKoboIdStrResponse());

        try {
            reply = replyRepository.save(reply);
        } catch (Exception e) {
            totalRepliesWithError++;
            response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
            return response;
        }
        //endregion

        //region Reply Details
        if (pIsNew == false) {
            replyDetailsRepository.deleteByReplyId(reply.getId());
        }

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
                    totalRepliesWithError++;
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
                    totalRepliesWithError++;
                    response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
                    return response;
                }
            }
        }

        //Attachments
        if (pIsNew == false) {
            replyAttachmentRepository.deleteByReplyId(reply.getId());
        }
        for (KoboAttachmentDTO attachmentDTO : replyFromKoboDTO.getAttachments()) {
            ReplyAttachment replyAttachment = new ReplyAttachment();
            replyAttachment.setReply(reply);
            replyAttachment.setFileName(attachmentDTO.getName());
            replyAttachment.setUrl(attachmentDTO.getUrlDownload());
            replyAttachment.setQuestionXPath(attachmentDTO.getQuestionXPath());

            try {
                replyAttachmentRepository.save(replyAttachment);
            } catch (Exception e) {
                totalRepliesWithError++;
                response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
                return response;
            }
        }
        //endregion


        //region SurveyToDo
        if (surveyToDo.getStatus().equals(SurveyToDoStatusConstants.REJECTED) && pIsNew == false) {
            surveyToDo.setStatus(SurveyToDoStatusConstants.RE_ANSWERED);
        } else surveyToDo.setStatus(SurveyToDoStatusConstants.ANSWERED);

        surveyToDo.setReply(reply);

        try {
            surveyToDo = surveyToDoRepository.save(surveyToDo);
        } catch (Exception e) {
            totalRepliesWithError++;
            response = new ResponseDTO("An error has occurred: " + e.toString(), null, true);
            return response;
        }
        //endregion

        response = new ResponseDTO("Successfully", replyFromKoboDTO);
        return response;
    }


    /*
     * Get the temporary link to edit or view a reply in Kobo.
     */
    public KoboReplyTempLinkDTO getTempLink(String pIdCodeSurveyKobo, Long pIdResponseKobo, String pType) {
        System.out.println("URL= " + koboBaseUrl);
        KoboReplyTempLinkDTO result = new KoboReplyTempLinkDTO();
        String path = "assets/" + pIdCodeSurveyKobo + "/data/" + pIdResponseKobo;
        path += (Objects.equals(pType, ReplyTypeTempLinkConstants.EDIT)) ? "/enketo/edit/?return_url=false" : "/enketo/view/?return_url=false";

        try {
            String url = koboBaseUrl + path;
            String tokenValue = "Token " + koboToken;
            RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);

            if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                InputStream inputStream = responseDTO.getResponse();
                ObjectMapper objectMapper = new ObjectMapper();
                Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

                if (jsonMap.containsKey("url")) {
                    result.setUrl((String) jsonMap.get("url"));
                    result.setVersionUId((String) jsonMap.get("version_uid"));
                }
            } else if (responseDTO.getCode() == 405 || responseDTO.getCode() == 429) {
                result.setErrorMessage("Please wait a 30 seconds and try again.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public List<Reply> getAllRepliesBySurvey(long pSurveyId) {
        return replyRepository.allBySurveyId(pSurveyId);
    }


    public void deleteAllByInstitution(long pInstitutionId) {
        List<Reply> relpies = replyRepository.allByInstitutionId(pInstitutionId);
        for (Reply reply : relpies) {
            replyDetailsRepository.deleteByReplyId(reply.getId());
            replyAttachmentRepository.deleteByReplyId(reply.getId());
            replyRepository.delete(reply);
        }
    }

}
