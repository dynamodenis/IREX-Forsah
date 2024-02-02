package org.irex.forsah.service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Scanner;

import org.irex.forsah.domain.Survey;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.service.dto.SurveyFromKoboDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.thymeleaf.context.Context;
import org.thymeleaf.spring6.SpringTemplateEngine;
import tech.jhipster.config.JHipsterProperties;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpHeaders;
import org.springframework.stereotype.Service;

import com.fasterxml.jackson.databind.ObjectMapper;


/**
 * Service for sending emails asynchronously.
 * <p>
 * We use the {@link Async} annotation to send emails asynchronously.
 */
@Service
public class SurveyService {

    private final Logger log = LoggerFactory.getLogger(SurveyService.class);

    private final SurveyRepository surveyRepository;
    private final String koboBaseUrl;
    private final String koboToken;

    public SurveyService(SurveyRepository surveyRepository,
                         @Value("${kobo.base-url}") String pKoboBaseUrl,
                         @Value("${kobo.token-super-admin}") String pKoboToken) {
        this.surveyRepository = surveyRepository;

        koboBaseUrl = pKoboBaseUrl;
        koboToken = pKoboToken;
    }

    public Optional<Survey> getByIdCode(String pIdCode) {
        return surveyRepository.findByIdCode(pIdCode);
    }

    public String getSurveyFromKobo(String pIdCodeSurveyKobo, String pVersionSurvey) {
        String result = "";
        String path = "assets/" + pIdCodeSurveyKobo + "/versions/" + pVersionSurvey + "/?format=json";

        try {
            String url = koboBaseUrl + path;
            URL urlObj = new URL(url);
            HttpURLConnection conn =  (HttpURLConnection) urlObj.openConnection();
            conn.setRequestMethod("GET");
            String tokenValue = "Token " + koboToken;
            conn.setRequestProperty("Authorization", tokenValue);
            conn.connect();

            int responseCode = conn.getResponseCode();

            InputStream inputStream;
            if (responseCode >= 200 && responseCode < 400) {
                inputStream = conn.getInputStream();
            } else {
                inputStream = conn.getErrorStream();
            }

            ObjectMapper objectMapper = new ObjectMapper();
            Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

            SurveyFromKoboDTO surveyFromKoboDTO = processSurveyJson(jsonMap, pIdCodeSurveyKobo);
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }


    private SurveyFromKoboDTO processSurveyJson(Map<String, Object> pJson, String pIdCodeSurvey) {
        SurveyFromKoboDTO surveyDto = new SurveyFromKoboDTO();
        surveyDto.setSurveyId(pIdCodeSurvey);
        
        for (Map.Entry<String, Object> entry : pJson.entrySet())  {
            String key = entry.getKey();
            Object value = entry.getValue();

            if ("uid".equals(key)) { // <--Version indetifier
                surveyDto.setSurveyVersion((String) value);
            } else if ("content".equals(key)) {
                Map<String, Object> content = (Map<String, Object>) value;
                for (Map.Entry<String, Object> contentEntry : content.entrySet()) {
                    String contentKey = contentEntry.getKey();
                    Object contentValue = contentEntry.getValue();
                    if ("survey".equals(contentKey)) {
                        List<Map<String, Object>> surveyQuestions = (List<Map<String, Object>>) contentValue;

                        for (Map<String, Object> srvQuestion : surveyQuestions) {
                            if (srvQuestion.containsKey("xpath")) {
                                String xpathValue = (String) srvQuestion.get("xpath");
                            } 
                        }
                    }
                }
            }
        }         
        return surveyDto;
    }
    
}
