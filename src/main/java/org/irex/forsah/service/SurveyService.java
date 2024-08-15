package org.irex.forsah.service;

import org.irex.forsah.domain.User;
import org.irex.forsah.repository.UserSurveyProjection;
import org.irex.forsah.repository.projections.SurveyInstitutionProjection;
import org.irex.forsah.repository.projections.SurveyItemListProjection;
import org.irex.forsah.repository.projections.SurveyProjection;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.dto.UserSurveyDTO;
import org.springframework.scheduling.annotation.Scheduled;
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
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.SurveyVersion;
import org.gaul.modernizer_maven_annotations.SuppressModernizer;
import org.irex.forsah.constants.SurveyIsNotDeleteableConstants;
import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.constants.SurveyTypeConstants;
import org.irex.forsah.domain.Question;
import org.irex.forsah.domain.QuestionOption;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.irex.forsah.repository.QuestionOptionRepository;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.service.dto.InstitutionMiniDTO;
import org.irex.forsah.service.dto.KoboQuestionChoiceDTO;
import org.irex.forsah.service.dto.KoboQuestionStructureDTO;
import org.irex.forsah.service.dto.KoboSurveyBasicDataDTO;
import org.irex.forsah.service.dto.KoboSurveyDeploymentDataDTO;
import org.irex.forsah.service.dto.RESTServResponseDTO;
import org.irex.forsah.service.dto.SurveyDTO;
import org.irex.forsah.service.dto.SurveyDeleteableResponseDTO;
import org.irex.forsah.service.dto.SurveyFromKoboDTO;
import org.irex.forsah.service.dto.SurveyInstitutionDTO;
import org.irex.forsah.service.dto.SurveyItemListDTO;
import org.irex.forsah.service.utils.StringUtil;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Value;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Service for Surveys operations (and versions of surveys).
 */
@Service
@Transactional
public class SurveyService {
    private final Logger log = LoggerFactory.getLogger(SurveyService.class);
    private final SurveyRepository surveyRepository;
    private final SurveyVersionRepository surveyVersionRepository;
    private final QuestionRepository questionRepository;
    private final QuestionOptionRepository questionOptionRepository;
    private final SyncConfigurationService syncConfigurationService;
    private final String koboBaseUrl;
    private final String koboToken;
    private final UserService userService;
    private final SurveyToDoService surveyToDoService;
    private final ReplyRepository replyRepository;
    private final SurveyToDoRepository surveyToDoRepository;

    public SurveyService(SurveyRepository surveyRepository,
                         SurveyVersionRepository surveyVersionRepository,
                         QuestionRepository questionRepository,
                         QuestionOptionRepository questionOptionRepository,
                         @Value("${kobo.base-url}") String pKoboBaseUrl,
                         @Value("${kobo.token-super-admin}") String pKoboToken,
                         UserService userService,
                         SurveyToDoService surveyToDoService,
                         SyncConfigurationService syncConfigurationService,
                         ReplyRepository replyRepository,
                         SurveyToDoRepository surveyToDoRepository) {
        this.surveyRepository = surveyRepository;
        this.surveyVersionRepository = surveyVersionRepository;
        this.questionRepository = questionRepository;
        this.questionOptionRepository = questionOptionRepository;
        koboBaseUrl = pKoboBaseUrl;
        koboToken = pKoboToken;
        this.userService = userService;
        this.surveyToDoService = surveyToDoService;
        this.syncConfigurationService = syncConfigurationService;
        this.replyRepository = replyRepository;
        this.surveyToDoRepository = surveyToDoRepository;
    }

    public Optional<Survey> getByIdCode(String pIdCode) {
        return surveyRepository.findByIdCode(pIdCode);
    }


    /**
     * This method synchronizes all surveys from Kobo's server. executes every 5 minutes.
     *
     * @return List<KoboSurveyBasicDataDTO> List of all surveys in Kobo's server.
     */
    @Scheduled(fixedRate = 5 * 60 * 1000)
    public List<KoboSurveyBasicDataDTO> syncAllSurveys() {

        // Check if the sync process is running
        if (!syncConfigurationService.isRunning_SurveysSyncStatus()) {
            log.info("");
            log.info("");
            log.info("");
            log.info("###################################################");
            log.info("########## SURVEYS SYNC IS NOT RUNNING ############");
            log.info("###################################################");
            log.info("");
            log.info("");
            log.info("");
            return new ArrayList<>();
        }

        List<KoboSurveyBasicDataDTO> listAllSurveys = new ArrayList<KoboSurveyBasicDataDTO>();
        String path = "assets/?format=json";

        try {
            String url = koboBaseUrl + path;
            String tokenValue = "Token " + koboToken;
            RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);

            if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                InputStream inputStream = responseDTO.getResponse();
                ObjectMapper objectMapper = new ObjectMapper();
                Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

                listAllSurveys = processAllSurveysJson(jsonMap);
                processEachSurvey(listAllSurveys);
                checkPublicLinks();
            } else {
                // TODO: Manage error code
            }
        } catch (Exception e) {
            log.error("Error occurred while syncing all surveys", e);
        }
        return listAllSurveys;
    }

    /**
     * This method processes the JSON with the list of all surveys in our Kobo's server
     * and returns a list of KoboSurveyBasicDataDTO objects.
     *
     * @param pJson
     * @return List<KoboSurveyBasicDataDTO> List of all surveys in Kobo's server.
     */
    @SuppressWarnings({"unchecked"})
    private List<KoboSurveyBasicDataDTO> processAllSurveysJson(Map<String, Object> pJson) {
        KoboSurveyBasicDataDTO surveyBasic = new KoboSurveyBasicDataDTO();
        List<KoboSurveyBasicDataDTO> listSurveysBasicData = new ArrayList<KoboSurveyBasicDataDTO>();
        String kind = "";
        String assetType = "";

        final String KIND = "asset";
        final String ASSET_TYPE = "survey";

        if (pJson.containsKey("results")) {
            Object resultsObj = pJson.get("results");
            List<Map<String, Object>> results = (List<Map<String, Object>>) resultsObj;

            for (Map<String, Object> survey : results) {
                kind = (String) survey.get("kind");
                assetType = (String) survey.get("asset_type");

                if (kind.equals(KIND) && assetType.equals(ASSET_TYPE)) {
                    surveyBasic = new KoboSurveyBasicDataDTO();
                    surveyBasic.setSurveyId((String) survey.get("uid"));
                    surveyBasic.setSurveyVersion((String) survey.get("version_id"));
                    surveyBasic.setName((String) survey.get("name"));
                    surveyBasic.setHasDeployment((Boolean) survey.get("has_deployment"));

                    listSurveysBasicData.add(surveyBasic);
                }
            }
        }

        return listSurveysBasicData;
    }


    /**
     * This method processes each survey in the list of surveys and save the structure of the survey in the database.
     *
     * @param pListSurveysBasicData List of surveys to process.
     */
    private void processEachSurvey(List<KoboSurveyBasicDataDTO> pListSurveysBasicData) {
        Optional<Survey> surveyOptional = Optional.empty();
        Optional<SurveyVersion> versionOptional = Optional.empty();
        Survey survey;
        boolean searchVersion;
        SurveyFromKoboDTO surveyStructure;

        int surveysSaved = 0;
        int onlyVersionsSaved = 0;
        int surveysProcessed = 0;
        int publicLinkSearched = 0;

        for (KoboSurveyBasicDataDTO surveyBasic : pListSurveysBasicData) {
            log.info("------- STARTING WITH Survey: " + surveyBasic.getName() + "-------");
            surveyOptional = getByIdCode(surveyBasic.getSurveyId());
            if (surveyOptional.isPresent()) {
                survey = surveyOptional.orElseThrow();
                // Check if the survey's name has changed in Kobo
                if (survey.getName() != null && !survey.getName().equals(surveyBasic.getName())) {
                    // Update the survey's name in the database
                    survey.setName(surveyBasic.getName());
                    if (surveyBasic.getName().toLowerCase().indexOf("data collection") != -1) {
                        survey.setType(SurveyTypeConstants.DATA_COLLECTION);
                    } else if (surveyBasic.getName().toLowerCase().indexOf("data analysis") != -1) {
                        survey.setType(SurveyTypeConstants.DATA_ANALYSIS_SCORING);
                    }
                    Integer sectionNumber = getSectionNumberFromName(surveyBasic.getName());
                    if (sectionNumber != null) {
                        survey.setSectionNumber(sectionNumber);
                    }
                    surveyRepository.save(survey);
                }

                versionOptional = getSurveyVersionByVersion(surveyBasic.getSurveyVersion());
                if (versionOptional.isPresent()) {
                    searchVersion = !(versionOptional.orElseThrow().getSurvey().getIdCode().equals(survey.getIdCode()));
                } else {
                    searchVersion = true;
                }

                if (searchVersion) {
                    KoboSurveyDeploymentDataDTO deploymentDataDTO = null;
                    surveyStructure = getSurveyFromKobo(surveyBasic.getSurveyId(), surveyBasic.getSurveyVersion());
                    if (surveyBasic.getHasDeployment()) {
                        deploymentDataDTO = getSurveyDeploymentData(surveyBasic.getSurveyId(), surveyStructure);
                    }
                    List<KoboQuestionStructureDTO> attachmentsStructure = deploymentDataDTO != null ? deploymentDataDTO.getAttachments() : null;
                    saveNewVersion(surveyStructure, survey, attachmentsStructure);
                    onlyVersionsSaved++;
                }
            } else {
                KoboSurveyDeploymentDataDTO deploymentDataDTO = null;
                surveyStructure = getSurveyFromKobo(surveyBasic.getSurveyId(), surveyBasic.getSurveyVersion());
                if (surveyBasic.getHasDeployment()) {
                    deploymentDataDTO = getSurveyDeploymentData(surveyBasic.getSurveyId(), surveyStructure);
                    if (deploymentDataDTO != null) {
                        surveyStructure = setSurveyPublicData(surveyBasic.getSurveyId(), surveyStructure, deploymentDataDTO);
                        publicLinkSearched++;
                    }
                }
                List<KoboQuestionStructureDTO> attachmentsStructure = deploymentDataDTO != null ? deploymentDataDTO.getAttachments() : null;
                survey = saveNewSurvey(surveyStructure, attachmentsStructure);
                if (survey != null) surveysSaved++;
            }

            surveysProcessed++;
            log.info("------- SURVEY DONE -------");
            log.info("");
        }
        log.info("");
        log.info("");
        log.info("");
        log.info("##################################################");
        log.info("############### PROCESS FINISHED #################");
        log.info("##################################################");
        log.info("########### Surveys processed: {}  ###############", surveysProcessed);
        log.info("########### Surveys saved: {}  ###############", surveysSaved);
        log.info("########### Public link searched: {}  ###############", publicLinkSearched);
        log.info("########### Only versions saved: {}  ###############", onlyVersionsSaved);
        log.info("##################################################");
    }

    private Integer getSectionNumberFromName(String pSurveyName) {

        String regex = "(?i)section\\s+(\\d{1,2})";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(pSurveyName);

        if (matcher.find()) {
            String numberStr = matcher.group(1);
            return Integer.parseInt(numberStr);
        }

        return null;
    }


    /**
     * This method searches for surveys that do not have a public link and sets it.
     */
    private void checkPublicLinks() {
        List<Survey> surveysWithoutPublicLink = surveyRepository.findByPublicLinkIsNullOrEmpty();
        SurveyFromKoboDTO surveyStructure = null;
        int publicLinkSearched = 0;

        for (Survey survey : surveysWithoutPublicLink) {
            KoboSurveyDeploymentDataDTO deploymentDataDTO = getSurveyDeploymentData(survey.getIdCode(), null);
            if (deploymentDataDTO != null) {
                surveyStructure = setSurveyPublicData(survey.getIdCode(), null, deploymentDataDTO);
                survey.setPublicLink(surveyStructure.getPublicLink());
                surveyRepository.save(survey);
                publicLinkSearched++;
            }
        }

        log.info("#### Public link searched: {} ####", publicLinkSearched);
    }

    /**
     * This method retrieves a survey from a service called Kobo.
     * It takes two parameters: an ID code for the survey and a version for the survey.
     *
     * @param pIdCodeSurveyKobo The ID code of the survey.
     * @param pVersionSurvey    The version of the survey.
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
                KoboSurveyDeploymentDataDTO deploymentDataDTO = getSurveyDeploymentData(result.getSurveyId(), result);
                if (deploymentDataDTO != null) {
                    result = setSurveyPublicData(pIdCodeSurveyKobo, result, deploymentDataDTO);
                }
            } else {
                log.error("Error occurred while getting survey from Kobo");
                // TODO: Manage error code
            }
        } catch (Exception e) {
            log.error(e.getMessage());
        }
        return result;
    }

    /**
     * This method retrieves a survey from a service called Kobo.
     * It takes two parameters: an ID code for the survey and a version for the survey.
     *
     * @param pJson         The ID code of the survey.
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
                    String label = (labels != null) ? StringUtil.truncateString((String) labels.get(0), 255) : "";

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
                        ArrayList descriptions = (ArrayList) srvQuestion.get("hint");

                        String choiceListName = "";

                        if (!shouldIgnoreField(xpathValue)) {
                            specificGroupChoices = null;
                            choiceListName = "";
                            if (srvQuestion.containsKey("select_from_list_name")) {
                                choiceListName = (String) srvQuestion.get("select_from_list_name");
                                specificGroupChoices = groupedChoices.get(choiceListName);
                            }

                            //TODO: Do not take the index 0, but take the index according to the array of languages
                            String label = (labels != null) ? StringUtil.truncateString((String) labels.get(0), 255) : "";
                            String description = (descriptions != null) ? (String) descriptions.get(0) : "";
                            KoboQuestionStructureDTO question = new KoboQuestionStructureDTO(xpathValue, nameValue, label, description);
                            if (specificGroupChoices != null && !specificGroupChoices.isEmpty()) {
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

    /**
     * This method sets the public link and name of a survey.
     *
     * @param pIdCodeSurveyKobo The ID code of the survey.
     * @param pSurveyFromKoboDTO The survey object.
     * @return SurveyFromKoboDTO The survey object with the public link and name set.
     */
    public SurveyFromKoboDTO setSurveyPublicData(String pIdCodeSurveyKobo, SurveyFromKoboDTO pSurveyFromKoboDTO, KoboSurveyDeploymentDataDTO pDeploymentData) {
        SurveyFromKoboDTO result = null;

        try {
            if (pSurveyFromKoboDTO != null) {
                pSurveyFromKoboDTO.setPublicLink(pDeploymentData.getLink());
                pSurveyFromKoboDTO.setName(pDeploymentData.getName());
                result = pSurveyFromKoboDTO;
            } else {
                result = new SurveyFromKoboDTO();
                result.setSurveyId(pIdCodeSurveyKobo);
                result.setPublicLink(pDeploymentData.getLink());
                result.setName(pDeploymentData.getName());
            }

        } catch (Exception e) {
            log.error(e.getMessage());
        }
        return result;
    }


    public KoboSurveyDeploymentDataDTO getSurveyDeploymentData(String pIdCodeSurveyKobo, SurveyFromKoboDTO pSurveyFromKoboDTO) {
        KoboSurveyDeploymentDataDTO result = null;
        String idCodeSurveyKobo = pSurveyFromKoboDTO != null ? pSurveyFromKoboDTO.getSurveyId() : pIdCodeSurveyKobo;
        String path = "assets/" + idCodeSurveyKobo + "/deployment/?format=json";

        try {
            String url = koboBaseUrl + path;
            String tokenValue = "Token " + koboToken;
            RESTServResponseDTO responseDTO = RESTService.GET(url, tokenValue);

            if (responseDTO.getCode() >= 200 && responseDTO.getCode() < 400) {
                InputStream inputStream = responseDTO.getResponse();
                ObjectMapper objectMapper = new ObjectMapper();
                Map<String, Object> jsonMap = objectMapper.readValue(inputStream, Map.class);

                result = processSurveyDeploymentJson(jsonMap, idCodeSurveyKobo);
            } else {
                // TODO: handle error
            }
        } catch (Exception e) {
            log.error(e.getMessage());
        }
        return result;
    }


    /**
     * This method searches for a deployment info about a survey in Kobo.
     *
     * @param pJson        The JSON with the deployment info.
     * @param pIdCodeSurvey The ID code of the survey.
     * @return String with the public link of the survey, or an empty string if the public link is not found.
     */
    @SuppressWarnings({"unchecked"})
    private KoboSurveyDeploymentDataDTO processSurveyDeploymentJson(Map<String, Object> pJson, String pIdCodeSurvey) {
        KoboSurveyDeploymentDataDTO surveyPublicData = new KoboSurveyDeploymentDataDTO();

        if (pJson.containsKey("asset")) {
            Map<String, Object> asset = (Map<String, Object>) pJson.get("asset");

            if (asset.containsKey("deployment__links")) {
                Map<String, Object> deploymentLinks = (Map<String, Object>) asset.get("deployment__links");

                if (deploymentLinks.containsKey("offline_url")) {
                    surveyPublicData.setLink((String) deploymentLinks.get("offline_url"));
                    surveyPublicData.setName((String) asset.get("name"));
                }
            }

            if (asset.containsKey("content")) {
                Map<String, Object> content = (Map<String, Object>) asset.get("content");

                if (content.containsKey("survey")) {
                    Object surveyObj = content.get("survey");
                    List<Map<String, Object>> questions = (List<Map<String, Object>>) surveyObj;

                    List<KoboQuestionStructureDTO> attachments = new ArrayList<KoboQuestionStructureDTO>();
                    List<KoboQuestionStructureDTO> beginGroups = new ArrayList<KoboQuestionStructureDTO>();

                    for (Map<String, Object> question : questions) {
                        String xpath = (String) question.get("$xpath");
                        if (question.containsKey("type") && question.get("type").equals("file")) {
                            ArrayList<String> labels = (ArrayList<String>) question.get("label");
                            String label = (labels != null) ? StringUtil.truncateString((String) labels.get(0), 255) : "";
                            attachments.add(new KoboQuestionStructureDTO(xpath, "", label, ""));
                        } else if (question.containsKey("type") && question.get("type").equals("begin_group")) {
                            ArrayList<String> labels = (ArrayList<String>) question.get("label");
                            String label = (labels != null) ? StringUtil.truncateString((String) labels.get(0), 255) : "";
                            beginGroups.add(new KoboQuestionStructureDTO(xpath, "", label, ""));
                        }
                    }

                    for (KoboQuestionStructureDTO attachment : attachments) {
                        String[] parts = attachment.getXpath().split("/");
                        String xPathSection = String.join("/", Arrays.copyOfRange(parts, 0, parts.length - 2));

                        for (KoboQuestionStructureDTO beginGroup : beginGroups) {
                            if (beginGroup.getXpath().equals(xPathSection)) {
                                attachment.setLabel(beginGroup.getLabel() + " | Evidences" );
                                break;
                            }
                        }
                    }

                    surveyPublicData.setAttachments(attachments);
                }
            }
        }

        return surveyPublicData;
    }


    @Transactional(rollbackFor = Exception.class)
    public Survey saveNewSurvey(SurveyFromKoboDTO pSurveyStructure, List<KoboQuestionStructureDTO> pAttachmentsStructure) {
        Survey tmpSurvey = new Survey();
        Survey newSurvey = new Survey();

        if (pSurveyStructure == null || pSurveyStructure.getSurveyId() == null || pSurveyStructure.getName() == null) {
            return null;
        }

        //region - Survey
        tmpSurvey.setIdCode(pSurveyStructure.getSurveyId());
        tmpSurvey.setPublicLink(pSurveyStructure.getPublicLink());
        tmpSurvey.setName(pSurveyStructure.getName());
        if (tmpSurvey.getName().toLowerCase().indexOf("data collection") != -1) {
            tmpSurvey.setType(SurveyTypeConstants.DATA_COLLECTION);
        } else if (tmpSurvey.getName().toLowerCase().indexOf("data analysis") != -1) {
            tmpSurvey.setType(SurveyTypeConstants.DATA_ANALYSIS_SCORING);
        }
        
        Integer sectionNumber = getSectionNumberFromName(tmpSurvey.getName());
        if (sectionNumber != null) {
            tmpSurvey.setSectionNumber(sectionNumber);
        }

        try {
            newSurvey = surveyRepository.save(tmpSurvey);
        } catch (Exception e) {
            // TODO: handle exception
            log.info("Error ocurred: " + e.toString());
        }
        //endregion

        //region - Version
        Optional<SurveyVersion> srvVersion = getSurveyVersionByVersion(pSurveyStructure.getSurveyVersion());
        if (srvVersion.isEmpty()) {
            SurveyVersion newSurveyVersion = new SurveyVersion();
            newSurveyVersion.setVersion(pSurveyStructure.getSurveyVersion());
            newSurveyVersion.setVersionDate(LocalDate.now());
            newSurveyVersion.setSurvey(newSurvey);

            try {
                newSurveyVersion = surveyVersionRepository.save(newSurveyVersion);
            } catch (Exception e) {
                // TODO: handle exception
                log.info("Error ocurred: " + e.toString());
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
            newQuestion.setDescription(questionDto.getDescription());

            if (pAttachmentsStructure != null && !pAttachmentsStructure.isEmpty()) {
                for (KoboQuestionStructureDTO attachment : pAttachmentsStructure) {
                    if (newQuestion.getKoboXPath().equals(attachment.getXpath())) {
                        newQuestion.setQuestion(attachment.getLabel());
                        pAttachmentsStructure.remove(attachment);
                        break;
                    }
                }
            }

            try {
                questionRepository.save(newQuestion);
            } catch (Exception e) {
                // TODO: handle exception
                log.info("Error ocurred: " + e.toString());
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
                    log.info("Error ocurred: " + e.toString());
                }
            }
            //endregion
        }
        //endregion

        return newSurvey;
    }


    @Transactional(rollbackFor = Exception.class)
    @SuppressModernizer
    public SurveyVersion saveNewVersion(SurveyFromKoboDTO pSurveyStructure, Survey pSurvey, List<KoboQuestionStructureDTO> pAttachmentsStructure) {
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
            log.info("Error occurred: " + e.toString());
        }
        //endregion

        //#region - Questions
        List<Question> questionsDB = questionRepository.findBySurveyId(pSurvey.getId());

        // We get the xpaths of the questions from the database and we convert it to a set of strings.
        Set<String> xpathSet = questionsDB.stream()
            .map(Question::getKoboXPath)
            .collect(Collectors.toSet());

        // We get the questions from the survey structure that do not have an xpath in the database.
        List<KoboQuestionStructureDTO> dtosWithoutXpathInQuestions = pSurveyStructure.getQuestions().stream()
            .filter(dto -> !xpathSet.contains(dto.getXpath()))
            .toList();

        for (KoboQuestionStructureDTO questionDto : dtosWithoutXpathInQuestions) {
            Question newQuestion = new Question();
            newQuestion.setSurvey(pSurvey);
            newQuestion.setQuestion(questionDto.getLabel());
            newQuestion.setKoboXPath(questionDto.getXpath());
            newQuestion.setKoboName(questionDto.getName());
            newQuestion.setDescription(questionDto.getDescription());

            if (pAttachmentsStructure != null && !pAttachmentsStructure.isEmpty()) {
                for (KoboQuestionStructureDTO attachment : pAttachmentsStructure) {
                    if (newQuestion.getKoboXPath().equals(attachment.getXpath())) {
                        newQuestion.setQuestion(attachment.getLabel());
                        pAttachmentsStructure.remove(attachment);
                        break;
                    }
                }
            }

            try {
                questionRepository.save(newQuestion);
            } catch (Exception e) {
                // TODO: handle exception
                log.error("Error occurred: " + e.getMessage());
            }
        }

        // We get the questions from the survey structure that have an xpath in the database.
        List<KoboQuestionStructureDTO> dtosWithXpathInQuestions = pSurveyStructure.getQuestions().stream()
            .filter(dto -> xpathSet.contains(dto.getXpath()))
            .toList();

        for (KoboQuestionStructureDTO questionDto : dtosWithXpathInQuestions) {
            Question questionDB = questionsDB.stream()
                .filter(q -> q.getKoboXPath().equals(questionDto.getXpath()))
                .findFirst()
                .orElse(null);
            
            if (questionDB != null) {
                questionDB.setSurvey(pSurvey);
                questionDB.setQuestion(questionDto.getLabel());
                questionDB.setKoboXPath(questionDto.getXpath());
                questionDB.setKoboName(questionDto.getName());
                questionDB.setDescription(questionDto.getDescription());

                if (pAttachmentsStructure != null && !pAttachmentsStructure.isEmpty()) {
                    for (KoboQuestionStructureDTO attachment : pAttachmentsStructure) {
                        if (questionDB.getKoboXPath().equals(attachment.getXpath())) {
                            questionDB.setQuestion(attachment.getLabel());
                            pAttachmentsStructure.remove(attachment);
                            break;
                        }
                    }
                }

                try {
                    questionRepository.save(questionDB);
                } catch (Exception e) {
                    // TODO: handle exception
                    log.error("Error occurred: " + e.getMessage());
                }
            }    
        }

        if (pAttachmentsStructure != null && !pAttachmentsStructure.isEmpty()) {
            for (KoboQuestionStructureDTO attachment : pAttachmentsStructure) {
                Question newQuestion = questionRepository.findByKoboXPathAndSurveyId(attachment.getXpath(), pSurvey.getId())
                    .orElse(new Question());
                newQuestion.setSurvey(pSurvey);
                newQuestion.setQuestion(attachment.getLabel());
                newQuestion.setKoboXPath(attachment.getXpath());
                newQuestion.setKoboName("");
                newQuestion.setDescription(attachment.getDescription());

                try {
                    questionRepository.save(newQuestion);
                } catch (Exception e) {
                    // TODO: handle exception
                    log.info("Error ocurred: " + e.toString());
                }
            }
        }
        //#endregion

        //region - Questions' options
        // This is a list of questions that have options and it is separated from the list of questions because an old question can have new options.
        List<KoboQuestionStructureDTO> questionsKoboWithOptions = pSurveyStructure.getQuestions().stream()
            .filter(dto -> dto.getChoices() != null && !dto.getChoices().isEmpty())
            .toList();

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
                            log.info("Error occurred: " + e.toString());
                        }
                    }
                }
            }
        }
        //endregion

        return newSurveyVersion;
    }

    //region Survey Version

    public Optional<SurveyVersion> getSurveyVersionByVersion(String pVersion) {
        return surveyVersionRepository.findByVersion(pVersion);
    }

    /**
     * @param login The login of the user.
     * @return List<UserSurveyDTO> List of surveys that the user can do.
     */
    public List<UserSurveyDTO> getSurveysByUser(final String login) {
        List<UserSurveyDTO> result = new ArrayList<>();
        Optional<User> userOptional = userService.getUserWithAuthoritiesByLogin(login);
        if (userOptional.isPresent()) {
            User user = userOptional.orElseThrow(() -> new RuntimeException("User not found"));
            List<UserSurveyProjection> projections = null;
            if (user.getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.ADMIN)
                                                          || a.getName().equals(AuthoritiesConstants.IREX_ADMIN))) {
                projections = surveyRepository.findAllSurveys();
            } else if (user.getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.USER))) {
                projections = surveyRepository.findSurveysToDoByUser(user.getId());
            } else if (user.getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.TVET_USER))) {
                projections = surveyRepository.findSurveysToDoByUser(user.getId());
            } else if (user.getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.TVET_ADMIN))) {
                projections = surveyRepository.findSurveysToDoByUser(user.getId());
            } else if (user.getAuthorities().stream().anyMatch(a -> a.getName().equals(AuthoritiesConstants.IREX_USER))) {
                projections = surveyRepository.findSurveysToDoByUser(user.getId());
            }
            assert projections != null;
            for (UserSurveyProjection projection : projections) {
                UserSurveyDTO dto = new UserSurveyDTO();
                dto.setInstitutionName(projection.getInstitutionName());
                dto.setSurveyName(projection.getSurveyName());
                dto.setLocatorId(projection.getLocatorId());
                dto.setLink(surveyToDoService.addUserToLink(projection.getLink(), user.getId()));
                dto.setStatus(projection.getStatus());
                dto.setComment(projection.getComment());
                dto.setReviewComment(projection.getReviewComment());
                dto.setSurveyKoboIdStr(projection.getSurveyKoboIdStr());
                dto.setReplyKoboId(projection.getReplyKoboId());
                dto.setTodoYear(projection.getTodoYear());
                dto.setTodoId(projection.getTodoId());
                result.add(dto);
            }
        }

        return result;
    }

    public List<Survey> getAllSurveys() {
        return surveyRepository.findAll();
    }

    public List<SurveyItemListDTO> getAllSurveysList() {
        Map<Long, SurveyItemListDTO> surveyMap = new HashMap<>();

        List<SurveyItemListProjection> projections = surveyRepository.findAllToList();
        
        for (SurveyItemListProjection projection : projections) {
            SurveyItemListDTO dto = surveyMap.get(projection.getId());
            
            if (dto == null) {
                dto = new SurveyItemListDTO();
                dto.setId(projection.getId());
                dto.setName(projection.getName());
                dto.setType(projection.getType());
                dto.setSectionNumber(projection.getSectionNumber());
                dto.setActivated(projection.isActivated());
                dto.setInstitutions(new ArrayList<>());
                surveyMap.put(projection.getId(), dto);
            }
            
            InstitutionMiniDTO institution = new InstitutionMiniDTO();
            institution.setId(projection.getInstitutionId());
            institution.setName(projection.getInstitutionName());
            institution.setAcronym(projection.getInstitutionAcronym());
            dto.getInstitutions().add(institution);
        }

        List<SurveyItemListDTO> result = new ArrayList<SurveyItemListDTO>(surveyMap.values());
        return result;
    }

    public SurveyDTO getOneById(Long pId) {
        SurveyDTO result = new SurveyDTO();
        List<SurveyProjection> projections = surveyRepository.findOneById(pId);

        if (projections.isEmpty()) {
            return null;
        }

        result.setId(projections.get(0).getId());
        result.setName(projections.get(0).getName());
        result.setType(projections.get(0).getType());
        result.setSectionNumber(projections.get(0).getSectionNumber());
        result.setActivated(projections.get(0).isActivated());
        result.setIdCode(projections.get(0).getIdCode());
        result.setPublicLink(projections.get(0).getPublicLink());
        result.setInstitutions(new ArrayList<>());

        for (SurveyProjection projection : projections) {
            InstitutionMiniDTO institution = new InstitutionMiniDTO();
            if (projection.getInstitutionId() != null) {
                institution.setId(projection.getInstitutionId());
                institution.setName(projection.getInstitutionName());
                institution.setAcronym(projection.getInstitutionAcronym());
                result.addInstitution(institution);
            }
        }

        return result;
    }


    public List<String> getAllTypes() {
        return SurveyTypeConstants.ALL_TYPES;
    }

    public SurveyDeleteableResponseDTO isDeletable(long pSurveyId) {
        SurveyDeleteableResponseDTO response = new SurveyDeleteableResponseDTO(false);
        List<Reply> replies = replyRepository.allBySurveyId(pSurveyId);
        if (replies.size() > 0) {
            response.setReasonCode(SurveyIsNotDeleteableConstants.HAVE_REPLIES);
            return response;
        }

        List<SurveyToDo> surveyToDos = surveyToDoService.findAllBySurvey(pSurveyId);
        if (surveyToDos.size() > 0) {
            boolean allPending = surveyToDos.stream()
                                .allMatch(survey -> SurveyToDoStatusConstants.PENDING.equals(survey.getStatus()));

            if (allPending) {
                response.setReasonCode(SurveyIsNotDeleteableConstants.HAVE_TODOS_PENDING);
            } else {
                response.setReasonCode(SurveyIsNotDeleteableConstants.HAVE_TODOS_NOT_PENDING);
            }
            for (SurveyToDo surveyToDo : surveyToDos) {
                response.addInstitution(surveyToDo.getInstitution().getName());
            }
            return response;
        }

        return new SurveyDeleteableResponseDTO(true);
    }

    @Transactional
    public void deleteSurvey(long pSurveyId) {
        try {
            surveyToDoRepository.deleteAllBySurvey(pSurveyId);
            surveyVersionRepository.deleteAllBySurvey(pSurveyId);
            questionOptionRepository.deleteAllBySurvey(pSurveyId);
            questionRepository.deleteAllBySurvey(pSurveyId);
            surveyRepository.deleteById(pSurveyId);
        } catch (Exception e) {
            throw new RuntimeException("Error occurred while deleting the survey", e);
        }
    }

    public List<SurveyInstitutionDTO> getAllByInstitution(long pInstitutionId) {
        List<SurveyInstitutionDTO> result = new ArrayList<SurveyInstitutionDTO>();
        List<SurveyInstitutionProjection> projections = surveyRepository.findAllByInstitution(pInstitutionId);

        for (SurveyInstitutionProjection projection : projections) {
            SurveyInstitutionDTO dto = new SurveyInstitutionDTO();
            dto.setSurveyId(projection.getSurveyId());
            dto.setSurveyName(projection.getSurveyName());
            dto.setInstitutionId(projection.getInstitutionId());
            result.add(dto);
        }

        return result;
    }
}
