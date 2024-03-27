package org.irex.forsah.service;

import org.springframework.transaction.annotation.Transactional;

import java.io.InputStream;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.stream.Collectors;

import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.domain.User;
import org.gaul.modernizer_maven_annotations.SuppressModernizer;
import org.irex.forsah.domain.ApplicationUser;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Question;
import org.irex.forsah.domain.QuestionOption;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.irex.forsah.repository.ApplicationUserRepository;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.QuestionOptionRepository;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.service.dto.KoboQuestionChoiceDTO;
import org.irex.forsah.service.dto.KoboQuestionStructureDTO;
import org.irex.forsah.service.dto.RESTServResponseDTO;
import org.irex.forsah.service.dto.ResponseDTO;
import org.irex.forsah.service.dto.SurveyFromKoboDTO;
import org.irex.forsah.service.utils.StringUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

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
    private final QuestionOptionRepository questionOptionRepository;
    private final ApplicationUserRepository applicationUserRepository;
    private final String koboBaseUrl;
    private final String koboToken;

    public SurveyService(SurveyRepository surveyRepository,
                         InstitutionRepository institutionRepository,
                         SurveyVersionRepository surveyVersionRepository,
                         QuestionRepository questionRepository,
                         QuestionOptionRepository questionOptionRepository,
                         ApplicationUserRepository applicationUserRepository,
                         @Value("${kobo.base-url}") String pKoboBaseUrl,
                         @Value("${kobo.token-super-admin}") String pKoboToken) {
        this.surveyRepository = surveyRepository;
        this.institutionRepository = institutionRepository;
        this.surveyVersionRepository = surveyVersionRepository;
        this.questionRepository = questionRepository;
        this.questionOptionRepository = questionOptionRepository;
        this.applicationUserRepository = applicationUserRepository;
        koboBaseUrl = pKoboBaseUrl;
        koboToken = pKoboToken;
    }

    public Optional<Survey> getByIdCode(String pIdCode) {
        return surveyRepository.findByIdCode(pIdCode);
    }
    /**
     * This method retrieves a survey from a service called Kobo.
     * It takes two parameters: an ID code for the survey and a version for the survey.
     *
     * @param pIdCodeSurveyKobo The ID code of the survey.
     * @param pVersionSurvey The version of the survey.
     * @return SurveyFromKoboDTO If the request to Kobo service is successful and the response code is between 200 and 400, it returns a SurveyFromKoboDTO object containing the survey data. If the response code is not between 200 and 400, it returns an empty SurveyFromKoboDTO object. If an exception occurs during the process, it prints the stack trace and returns an empty SurveyFromKoboDTO object.
     */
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
    /**
     * This method retrieves a survey from a service called Kobo.
     * It takes two parameters: an ID code for the survey and a version for the survey.
     *
     * @param pJson The ID code of the survey.
     * @param pIdCodeSurvey The version of the survey.
     * @return SurveyFromKoboDTO If the request to Kobo service is successful and the response code is between 200 and 400, it returns a SurveyFromKoboDTO object containing the survey data. If the response code is not between 200 and 400, it returns an empty SurveyFromKoboDTO object. If an exception occurs during the process, it prints the stack trace and returns an empty SurveyFromKoboDTO object.
     */
    @SuppressWarnings({"unchecked", "rawtypes"})
    private SurveyFromKoboDTO processSurveyJson(Map<String, Object> pJson, String pIdCodeSurvey) {
        SurveyFromKoboDTO surveyDto = new SurveyFromKoboDTO();
        Map<String, List<KoboQuestionChoiceDTO>> groupedChoices = new HashMap<>();
        List<KoboQuestionChoiceDTO> specificGroupChoices = null;

        surveyDto.setSurveyId(pIdCodeSurvey);

        if (pJson.containsKey("uid")) {
            surveyDto.setSurveyVersion((String) pJson.get("uid"));
        } else {
            throw new RuntimeException("The survey version is not present in the JSON");
        }

        if (pJson.containsKey("content")) {
            Map<String, Object> content = (Map<String, Object>) pJson.get("content");

            //region - Options of questions
            if (content.containsKey("choices")) {
                Object choicesObj = content.get("choices");
                List<Map<String, Object>> choices = (List<Map<String, Object>>) choicesObj;

                for (Map<String, Object> choice : choices) {
                    String listName = (String) choice.get("list_name");
                    String value = (String) choice.get("name");
                    ArrayList labels = (ArrayList) choice.get("label");
                    String label = (labels != null) ? StringUtil.truncateString((String) labels.get(0), 255)  : "";

                    KoboQuestionChoiceDTO dto = new KoboQuestionChoiceDTO(label, value);
                    groupedChoices.computeIfAbsent(listName, k -> new ArrayList<>()).add(dto);
                }
            }
            //endregion

            //region - Survey's questions
            if (content.containsKey("survey")) {
                Object contentValue = content.get("survey");

                List<Map<String, Object>> surveyQuestions = (List<Map<String, Object>>) contentValue;

                for (Map<String, Object> srvQuestion : surveyQuestions) {
                    if (srvQuestion.containsKey("$xpath")) {
                        String xpathValue = (String) srvQuestion.get("$xpath");
                        String nameValue = (String) srvQuestion.get("name");
                        ArrayList labels = (ArrayList) srvQuestion.get("label");
                        String choiceListName = "";

                        if (shouldIgnoreField(xpathValue) == false) {
                            specificGroupChoices = null;
                            choiceListName = "";
                            if (srvQuestion.containsKey("select_from_list_name")) {
                                choiceListName = (String) srvQuestion.get("select_from_list_name");
                                specificGroupChoices = groupedChoices.get(choiceListName);
                            }

                            //TODO: Do not take the index 0, but take the index according to the array of languages
                            String label = (labels != null) ? (String) labels.get(0) : "";
                            KoboQuestionStructureDTO question = new KoboQuestionStructureDTO(xpathValue, nameValue, label);
                            if (specificGroupChoices != null && specificGroupChoices.size() > 0) {
                                question.setChoices(specificGroupChoices);
                            }
                            surveyDto.addQuestion(question);
                        }
                    }
                }
            }
            //endregion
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

        Institution institution;
        if (pSurveyStructure.getInstitutionName() == null || pSurveyStructure.getInstitutionName() == "") {
            institution = institutionRepository.findByName("Institution Test")
                                               .orElseThrow(() -> new RuntimeException("Institution not found with name: Institution Test"));
            tmpSurvey.setInstitution(institution);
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

            //region - Questions' options
            QuestionOption qOption = null;
            for (KoboQuestionChoiceDTO choice : questionDto.getChoices()) {
                qOption = new QuestionOption();
                qOption.setQuestion(newQuestion);
                qOption.setName(choice.getName());
                qOption.setValue(choice.getValue());

                try {
                    questionOptionRepository.save(qOption);
                } catch (Exception e) {
                    // TODO: handle exception
                    System.out.println("Error ocurred: " + e.toString());
                }
            }
            //endregion
        }
        //endregion

        return newSurvey;
    }



    @Transactional(rollbackFor = Exception.class)
    @SuppressModernizer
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

        //region - Questions' options
        // This is a list of questions that have options and it is separated from the list of questions because an old question can have new options.
        List<KoboQuestionStructureDTO> questionsKoboWithOptions = pSurveyStructure.getQuestions().stream()
            .filter(dto -> dto.getChoices() != null && dto.getChoices().size() > 0)
            .collect(Collectors.toList());

        for (KoboQuestionStructureDTO questionKoboWithOptDto : questionsKoboWithOptions) {
            Optional<Question> questionOptional = questionRepository.findByKoboXPathAndSurveyId(questionKoboWithOptDto.getXpath(), pSurvey.getId());

            if (questionOptional.isPresent()) {
                Question questionDB = questionOptional.get();

                // We get the options of the question from the database and we convert it to a set of strings with the values of the options.
                Set<String> optionsValueDBSet = questionDB.getQuestionOptions().stream()
                    .map(QuestionOption::getValue)
                    .collect(Collectors.toSet());

                // We go through the options of the question from Kobo and we add the new options to the database if it does not exist.
                for (KoboQuestionChoiceDTO choiceKoboDto : questionKoboWithOptDto.getChoices()) {
                    if (!optionsValueDBSet.contains(choiceKoboDto.getValue())) {
                        QuestionOption qOption = new QuestionOption();
                        qOption.setQuestion(questionDB);
                        qOption.setName(choiceKoboDto.getName());
                        qOption.setValue(choiceKoboDto.getValue());

                        try {
                            questionOptionRepository.save(qOption);
                        } catch (Exception e) {
                            // TODO: handle exception
                            System.out.println("Error ocurred: " + e.toString());
                        }
                    }
                }
            }
        }
        //endregion

        return newSurveyVersion;
    }

    /**
     * This method retrieves surveys associated with a user from a service called Kobo.
     * It takes two parameters: a username and an API key.
     *
     * @param pUsername The username of the user.
     * @param pApiKey The API key of the user.
     * @return ResponseEntity<ResponseDTO> If the user is found and the request to Kobo service is successful, it returns a ResponseEntity with a ResponseDTO containing the survey IDs, and an HTTP status of OK. If the user is not found or the username does not match, it returns a ResponseEntity with a ResponseDTO indicating that the user was not found, and an HTTP status of NOT_FOUND. If an exception occurs during the process, it returns a ResponseEntity with a ResponseDTO containing the exception, and an HTTP status of INTERNAL_SERVER_ERROR.
     */
    public ResponseEntity<ResponseDTO> getSurveysByUserFromKobo(String pUsername, String pApiKey) {
        ResponseEntity<ResponseDTO> response = null;
        ResponseDTO resultDto = null;

        Optional<ApplicationUser> appUser = applicationUserRepository.findOneByToken(pApiKey);
        if (appUser.isPresent() == false) {
            log.info("User not found by apiKey: " + pApiKey);
            resultDto = new ResponseDTO("User not found", null, true);
            response = new ResponseEntity<ResponseDTO>(resultDto, HttpStatus.NOT_FOUND);
        } else {
            User user = appUser.orElseThrow().getInternalUser();
            if (user.getLogin().equals(pUsername) == false) {
                log.info("User found by apiKey: " + pApiKey + " but with different username. Username searched: " + pUsername + " - Username found: " + user.getLogin());
                resultDto = new ResponseDTO("User not found", null, true);
                response = new ResponseEntity<ResponseDTO>(resultDto, HttpStatus.NOT_FOUND);
            } else {
                String path = "assets/?format=json";

                try {
                    String url = koboBaseUrl + path;
                    String tokenValue = "Token " + pApiKey;
                    RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);

                    if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                        InputStream inputStream = responseDTO.getResponse();
                        ObjectMapper objectMapper = new ObjectMapper();
                        Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

                        List<String> surveysIds = getSurveysIdFromJson(jsonMap);
                        resultDto = new ResponseDTO("", surveysIds, false);
                        response = new ResponseEntity<ResponseDTO>(resultDto, HttpStatus.OK);
                    } else {}
                } catch (Exception e) {
                    resultDto = new ResponseDTO("Error occurred", e, true);
                    response = new ResponseEntity<ResponseDTO>(resultDto, HttpStatus.INTERNAL_SERVER_ERROR);
                }
            }
        }
        return response;
    }

    /**
     * Retrieves survey IDs from a JSON object.
     *
     * @param  pJson  the JSON object containing survey data
     * @return       a list of survey IDs
     */
    @SuppressWarnings({"unchecked"})
    private List<String> getSurveysIdFromJson(Map<String, Object> pJson) {
        List<String> surveyIds = new ArrayList<>();

        if (pJson.containsKey("count") && pJson.containsKey("results")) {
            int count = (int) pJson.get("count");
            if (count > 0) {
                List<Map<String, Object>> forms = (List<Map<String, Object>>) pJson.get("results");

                for (Map<String, Object> form : forms) {
                    if (form.containsKey("uid")) {
                        surveyIds.add((String) form.get("uid"));
                    }
                }
            }
        }

        return surveyIds;
    }

    //region Survey Version

    public Optional<SurveyVersion> getSurveyVersionByVersion(String pVersion) {
        return surveyVersionRepository.findByVersion(pVersion);
    }

    //endregion
}
