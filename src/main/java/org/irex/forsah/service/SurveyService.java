package org.irex.forsah.service;

import org.springframework.transaction.annotation.Transactional;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Scanner;
import java.util.Set;
import java.util.stream.Collectors;

import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Question;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.service.dto.KoboQuestionStructureDTO;
import org.irex.forsah.service.dto.RESTServResponseDTO;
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
 * Service for Surveys operations (and versions of surveys).
 */
@Service
public class SurveyService {

    private final Logger log = LoggerFactory.getLogger(SurveyService.class);

    private final SurveyRepository surveyRepository;
    private final InstitutionRepository institutionRepository;
    private final SurveyVersionRepository surveyVersionRepository;
    private final QuestionRepository questionRepository;
    private final String koboBaseUrl;
    private final String koboToken;

    public SurveyService(SurveyRepository surveyRepository,
                         InstitutionRepository institutionRepository,
                         SurveyVersionRepository surveyVersionRepository,
                         QuestionRepository questionRepository,
                         @Value("${kobo.base-url}") String pKoboBaseUrl,
                         @Value("${kobo.token-super-admin}") String pKoboToken) {
        this.surveyRepository = surveyRepository;
        this.institutionRepository = institutionRepository;
        this.surveyVersionRepository = surveyVersionRepository;
        this.questionRepository = questionRepository;
        koboBaseUrl = pKoboBaseUrl;
        koboToken = pKoboToken;
    }

    public Optional<Survey> getByIdCode(String pIdCode) {
        return surveyRepository.findByIdCode(pIdCode);
    }

    public SurveyFromKoboDTO getSurveyFromKobo(String pIdCodeSurveyKobo, String pVersionSurvey) {
        SurveyFromKoboDTO result = new SurveyFromKoboDTO();
        String path = "assets/" + pIdCodeSurveyKobo + "/versions/" + pVersionSurvey + "/?format=json";

        try {
            String url = koboBaseUrl + path;
            String tokenValue = "Token " + koboToken;
            RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);
            
            if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                InputStream inputStream = responseDTO.getResponse();
                ObjectMapper objectMapper = new ObjectMapper();
                Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);
    
                result = processSurveyJson(jsonMap, pIdCodeSurveyKobo);
            } else {
                // TODO: Manage error code
            }            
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
                    if ("survey".equals(contentKey)) {
                        Object contentValue = contentEntry.getValue();
                        List<Map<String, Object>> surveyQuestions = (List<Map<String, Object>>) contentValue;

                        for (Map<String, Object> srvQuestion : surveyQuestions) {
                            if (srvQuestion.containsKey("$xpath")) {
                                String xpathValue = (String) srvQuestion.get("$xpath");
                                String nameValue = (String) srvQuestion.get("name");                                
                                ArrayList labels = (ArrayList) srvQuestion.get("label");

                                if (shouldIgnoreField(xpathValue) == false) {
                                    //TODO: Do not take the index 0, but take the index according to the array of languages
                                    String label = (labels != null) ? (String) labels.get(0) : "";
                                    KoboQuestionStructureDTO question = new KoboQuestionStructureDTO(xpathValue, nameValue, label);
                                    surveyDto.addQuestion(question);
                                }  
                            }                            
                        }
                    }
                }
            }
        }         
        return surveyDto;
    }

    private static boolean shouldIgnoreField(String keyField) {
        List<String> fieldsToIngnore = Arrays.asList("start", "end", "username", "Reviewer_comment");
        for (String ignoreItem : fieldsToIngnore) {
            if (ignoreItem.equals(keyField)) {
                return true;
            }
        }
        return false;
    }
    

    @Transactional(rollbackFor = Exception.class)
    public Survey saveNewSurvey(SurveyFromKoboDTO pSurveyStructure) {
        Survey tmpSurvey = new Survey();
        Survey newSurvey = new Survey();

        //region - Survey
        tmpSurvey.setIdCode(pSurveyStructure.getSurveyId());

        Optional<Institution> institution;
        if (pSurveyStructure.getInstitutionName() == null || pSurveyStructure.getInstitutionName() == "") {
            institution = institutionRepository.findByName("Institution Test");
            if (institution.isPresent()) {
                tmpSurvey.setInstitution(institution.get());
            }  
        }
        
        try {
            newSurvey = surveyRepository.save(tmpSurvey);
        } catch (Exception e) {
            // TODO: handle exception
            System.out.println("Error ocurred: " + e.toString());
        }
        //endregion

        //region - Version
        Optional<SurveyVersion> srvVersion = getSurveyVersionByVersion(pSurveyStructure.getSurveyVersion());
        if (srvVersion.isPresent() == false) {
            SurveyVersion newSurveyVersion = new SurveyVersion();
            newSurveyVersion.setVersion(pSurveyStructure.getSurveyVersion());
            newSurveyVersion.setVersionDate(LocalDate.now());
            newSurveyVersion.setSurvey(newSurvey);

            try {
                newSurveyVersion = surveyVersionRepository.save(newSurveyVersion);
            } catch (Exception e) {
                // TODO: handle exception
                System.out.println("Error ocurred: " + e.toString());
            }
        }
        //endregion

        //region - Questions
        //In this method, you asume that all questions are new.
        for (KoboQuestionStructureDTO questionDto : pSurveyStructure.getQuestions()) {
            Question newQuestion = new Question();
            newQuestion.setSurvey(newSurvey);
            newQuestion.setQuestion(questionDto.getLabel());
            newQuestion.setKoboXPath(questionDto.getXpath());
            newQuestion.setKoboName(questionDto.getName());

            try {
                questionRepository.save(newQuestion);
            } catch (Exception e) {
                // TODO: handle exception
                System.out.println("Error ocurred: " + e.toString());
            }
        }
        //endregion

        return newSurvey;
    }



    @Transactional(rollbackFor = Exception.class)
    public SurveyVersion saveNewVersion(SurveyFromKoboDTO pSurveyStructure, Survey pSurvey) {
        SurveyVersion newSurveyVersion;

        //region - Version
        newSurveyVersion = new SurveyVersion();
        newSurveyVersion.setVersion(pSurveyStructure.getSurveyVersion());
        newSurveyVersion.setVersionDate(LocalDate.now());
        newSurveyVersion.setSurvey(pSurvey);

        try {
            newSurveyVersion = surveyVersionRepository.save(newSurveyVersion);
        } catch (Exception e) {
            // TODO: handle exception
            System.out.println("Error ocurred: " + e.toString());
        }        
        //endregion

        //region - Questions
        List<Question> questionsDB = questionRepository.findBySurveyId(pSurvey.getId());

        Set<String> xpathSet = questionsDB.stream()
            .map(Question::getKoboXPath)
            .collect(Collectors.toSet());

        List<KoboQuestionStructureDTO> dtosWithoutXpathInQuestions = pSurveyStructure.getQuestions().stream()
            .filter(dto -> !xpathSet.contains(dto.getXpath()))
            .collect(Collectors.toList());

        for (KoboQuestionStructureDTO questionDto : dtosWithoutXpathInQuestions) {
            Question newQuestion = new Question();
            newQuestion.setSurvey(pSurvey);
            newQuestion.setQuestion(questionDto.getLabel());
            newQuestion.setKoboXPath(questionDto.getXpath());
            newQuestion.setKoboName(questionDto.getName());

            try {
                questionRepository.save(newQuestion);
            } catch (Exception e) {
                // TODO: handle exception
                System.out.println("Error ocurred: " + e.toString());
            }
        }
        //endregion

        return newSurveyVersion;
    }


    //region Survey Version

    public Optional<SurveyVersion> getSurveyVersionByVersion(String pVersion) {
        return surveyVersionRepository.findByVersion(pVersion);
    }

    //endregion
}
