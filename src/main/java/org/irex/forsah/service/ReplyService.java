package org.irex.forsah.service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import org.irex.forsah.domain.User;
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

/**
 * Service for sending emails asynchronously.
 * <p>
 * We use the {@link Async} annotation to send emails asynchronously.
 */
@Service
public class ReplyService {

    private final Logger log = LoggerFactory.getLogger(ReplyService.class);


    //    private static final String USER = "user";
    //
    //    private static final String BASE_URL = "baseUrl";
    //
    //    private final JHipsterProperties jHipsterProperties;
    //
    //    private final JavaMailSender javaMailSender;
    //
    //    private final MessageSource messageSource;
    //
    //    private final SpringTemplateEngine templateEngine;

    //    public ReplyService(
    //        JHipsterProperties jHipsterProperties,
    //        JavaMailSender javaMailSender,
    //        MessageSource messageSource,
    //        SpringTemplateEngine templateEngine
    //    ) {
    //        this.jHipsterProperties = jHipsterProperties;
    //        this.javaMailSender = javaMailSender;
    //        this.messageSource = messageSource;
    //        this.templateEngine = templateEngine;
    //    }

    public ReplyService() {}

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

        ReplyFromKoboDTO replyFromKoboDTO = processJsonFromKobo(pJsonRequest);



        return replyFromKoboDTO;
    }





    //
    //    @Async
    //    public void sendEmail(String to, String subject, String content, boolean isMultipart, boolean isHtml) {
    //        this.sendEmailSync(to, subject, content, isMultipart, isHtml);
    //    }

    //    private void sendEmailSync(String to, String subject, String content, boolean isMultipart, boolean isHtml) {
    //        log.debug(
    //            "Send email[multipart '{}' and html '{}'] to '{}' with subject '{}' and content={}",
    //            isMultipart,
    //            isHtml,
    //            to,
    //            subject,
    //            content
    //        );
    //
    //        // Prepare message using a Spring helper
    //        MimeMessage mimeMessage = javaMailSender.createMimeMessage();
    //        try {
    //            MimeMessageHelper message = new MimeMessageHelper(mimeMessage, isMultipart, StandardCharsets.UTF_8.name());
    //            message.setTo(to);
    //            message.setFrom(jHipsterProperties.getMail().getFrom());
    //            message.setSubject(subject);
    //            message.setText(content, isHtml);
    //            javaMailSender.send(mimeMessage);
    //            log.debug("Sent email to User '{}'", to);
    //        } catch (MailException | MessagingException e) {
    //            log.warn("Email could not be sent to user '{}'", to, e);
    //        }
    //    }
    //
    //    @Async
    //    public void sendEmailFromTemplate(User user, String templateName, String titleKey) {
    //        this.sendEmailFromTemplateSync(user, templateName, titleKey);
    //    }
    //
    //    private void sendEmailFromTemplateSync(User user, String templateName, String titleKey) {
    //        if (user.getEmail() == null) {
    //            log.debug("Email doesn't exist for user '{}'", user.getLogin());
    //            return;
    //        }
    //        Locale locale = Locale.forLanguageTag(user.getLangKey());
    //        Context context = new Context(locale);
    //        context.setVariable(USER, user);
    //        context.setVariable(BASE_URL, jHipsterProperties.getMail().getBaseUrl());
    //        String content = templateEngine.process(templateName, context);
    //        String subject = messageSource.getMessage(titleKey, null, locale);
    //        this.sendEmailSync(user.getEmail(), subject, content, false, true);
    //    }
    //
    //    @Async
    //    public void sendActivationEmail(User user) {
    //        log.debug("Sending activation email to '{}'", user.getEmail());
    //        this.sendEmailFromTemplateSync(user, "mail/activationEmail", "email.activation.title");
    //    }
    //
    //    @Async
    //    public void sendCreationEmail(User user) {
    //        log.debug("Sending creation email to '{}'", user.getEmail());
    //        this.sendEmailFromTemplateSync(user, "mail/creationEmail", "email.activation.title");
    //    }
    //
    //    @Async
    //    public void sendPasswordResetMail(User user) {
    //        log.debug("Sending password reset email to '{}'", user.getEmail());
    //        this.sendEmailFromTemplateSync(user, "mail/passwordResetEmail", "email.reset.title");
    //    }
}
