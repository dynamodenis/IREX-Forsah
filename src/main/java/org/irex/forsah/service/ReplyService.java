package org.irex.forsah.service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;

import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.SurveyRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.MessageSource;
import org.springframework.mail.MailException;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.thymeleaf.context.Context;
import org.thymeleaf.spring6.SpringTemplateEngine;
import tech.jhipster.config.JHipsterProperties;
import java.util.regex.Pattern;
import java.util.regex.Matcher;

import org.irex.forsah.service.dto.KoboAttachmentDTO;
import org.irex.forsah.service.dto.ReplyFromKoboDTO;
import org.irex.forsah.service.dto.SurveyFromKoboDTO;

/**
 * Service for sending emails asynchronously.
 * <p>
 * We use the {@link Async} annotation to send emails asynchronously.
 */
@Service
public class ReplyService {

    private final Logger log = LoggerFactory.getLogger(ReplyService.class);


    private final SurveyService surveyService;

    public ReplyService(SurveyService surveyService) {
        this.surveyService = surveyService;
    }

    //public ReplyService() {}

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
                } else if ("_attachments".equals(key)) { // <-- Attachments
                    List<Map<String, Object>> attachments = (List<Map<String, Object>>) value;
                    int counter = 1;
                    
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



    public ReplyFromKoboDTO saveNewReplyFromKobo(Map<String, Object> pJsonRequest) {
        SurveyFromKoboDTO surveyStructure = null;
        ReplyFromKoboDTO replyFromKoboDTO = processJsonFromKobo(pJsonRequest);
        Optional<Survey> optionalSurvey = surveyService.getByIdCode(replyFromKoboDTO.getSurveyId());
        Survey survey;
               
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


        return replyFromKoboDTO;
    }



}
