package org.irex.forsah.service;


import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.constants.SurveyTypeConstants;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.ReplyAttachmentRepository;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.repository.projections.ReplyAttachmentProjection;
import org.irex.forsah.service.dto.ResponseDTO;
import org.irex.forsah.service.dto.ReviewDetailAttachmentGroupDTO;
import org.irex.forsah.service.dto.ReviewDetailObjectDTO;
import org.irex.forsah.service.dto.ReviewHeaderObjectDTO;
import org.irex.forsah.service.specifications.SurveyToDoSpecification;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.Query;
import jakarta.transaction.Transactional;

import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;

/**
 * Service for handling SurveyToDos.
 */
@Service
public class SurveyToDoService {


    public static final String KOBO_PARAM_TODO_ID = "_todoId";
    public static final String KOBO_PARAM_LOCATOR_ID = "_locatorId";
    public static final String KOBO_PARAM_USER = "_appUser";

    private final Logger log = LoggerFactory.getLogger(SurveyToDoService.class);

    private final SurveyToDoRepository surveyToDoRepository;
    private final InstitutionRepository institutionRepository;
    private final ReplyAttachmentRepository replyAttachmentRepository;
    private final UserRepository userRepository;
    private final ReplyRepository replyRepository;

    public SurveyToDoService(SurveyToDoRepository surveyToDoRepository,
                             InstitutionRepository institutionRepository,
                             ReplyAttachmentRepository replyAttachmentRepository,
                             UserRepository userRepository,
                             ReplyRepository replyRepository) {
        this.surveyToDoRepository = surveyToDoRepository;
        this.institutionRepository = institutionRepository;
        this.replyAttachmentRepository = replyAttachmentRepository;
        this.userRepository = userRepository;
        this.replyRepository = replyRepository;
    }

    //public SurveyToDoService() {}

    @PersistenceContext
    private EntityManager entityManager;

    public int generateNewLocatorId() {
        Query query = entityManager.createNativeQuery("SELECT nextval('survey_todo_locator_id_seq')");
        return ((Number) query.getSingleResult()).intValue();
    }

    public List<String> getAllStates() {
        return SurveyToDoStatusConstants.ALL_STATES;
    }

    public String buildLink(SurveyToDo pSurveyToDo) {
        String entityLink = pSurveyToDo.getSurvey().getPublicLink()
            + "/?&d[" + KOBO_PARAM_LOCATOR_ID + "]=" + pSurveyToDo.getLocatorId()
            + "&d[" + KOBO_PARAM_TODO_ID + "]=" + pSurveyToDo.getId();

        return entityLink;
    }

    public String addUserToLink(String pLink, Long pIdUser) {
        return pLink + "&d[" + KOBO_PARAM_USER + "]=" + pIdUser;
    }

    public List<ReviewHeaderObjectDTO> getSurveyToDoForReview(Long pUserId, LocalDate pFilterDateSubmittedFrom, LocalDate pFilterDateSubmittedTo, Integer pFilterYear, String pFilterStates) {
        List<ReviewHeaderObjectDTO> resultList = new ArrayList<ReviewHeaderObjectDTO>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("MM-dd-yyyy");

        List<String> states = pFilterStates != null ? Arrays.asList(pFilterStates.split(",")) : new ArrayList<String>();
        if (states.isEmpty()) states = SurveyToDoStatusConstants.WITHOUT_PENDING;

        // Step 1: Get all institutions linked to the user
        List<Institution> institutions = institutionRepository.findByUser(pUserId);
        for (Institution institution : institutions) {

            //#region Review Header (Institution Information)
            ReviewHeaderObjectDTO reviewHeaderObjectDTO = new ReviewHeaderObjectDTO();
            reviewHeaderObjectDTO.setInstitutionName(institution.getName());
            reviewHeaderObjectDTO.setInstitutionAddress(institution.getAddress());
            reviewHeaderObjectDTO.setInstitutionRegion(institution.getRegion().getName());

            String governorate = institution.getGovernorate() != null ? institution.getGovernorate().getName() : "";
            reviewHeaderObjectDTO.setInstitutionGovernorate(governorate);

            reviewHeaderObjectDTO.setInstitutionContactName(institution.getFocalPointName());
            reviewHeaderObjectDTO.setInstitutionEmail(institution.getEmail());
            reviewHeaderObjectDTO.setInstitutionPhone(institution.getTelephone());
            reviewHeaderObjectDTO.setInstitutionMobilePhone(institution.getMobilePhone());
            //#endregion

            // Step 2: Get all SurveyToDo linked to the institution

            List<SurveyToDo> surveyToDos = surveyToDoRepository.findAllByInstitutionIdAndStatus(institution.getId(), states);

            List<SurveyToDo> dataCollectionSurveys = new ArrayList<SurveyToDo>();
            List<ReviewDetailObjectDTO> details = new ArrayList<ReviewDetailObjectDTO>();
            for (SurveyToDo surveyToDo : surveyToDos) {
                Survey survey = surveyToDo.getSurvey();

                if (survey != null) {
                    if (pFilterYear != null && !pFilterYear.equals(surveyToDo.getYear())) continue;
                    if (pFilterDateSubmittedFrom != null && surveyToDo.getReply().getDate().isBefore(pFilterDateSubmittedFrom)) continue;
                    if (pFilterDateSubmittedTo != null && surveyToDo.getReply().getDate().isAfter(pFilterDateSubmittedTo)) continue;

                    if (survey.getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {

                        //#region Review Detail (SurveyToDo Information)
                        ReviewDetailObjectDTO reviewDetailObjectDTO = new ReviewDetailObjectDTO();
                        reviewDetailObjectDTO.setTodoId(surveyToDo.getId());
                        reviewDetailObjectDTO.setLocatorId(surveyToDo.getLocatorId());
                        reviewDetailObjectDTO.setYear(surveyToDo.getYear());
                        reviewDetailObjectDTO.setTodoStatus(surveyToDo.getStatus());
                        reviewDetailObjectDTO.setTodoSurveyId(survey.getId());
                        reviewDetailObjectDTO.setTodoReplyId(surveyToDo.getReply().getId());
                        reviewDetailObjectDTO.setTodoComment(surveyToDo.getComment());
                        //#endregion

                        //#region Review Detail (Survey Information)
                        reviewDetailObjectDTO.setSurveyName(surveyToDo.getYear() + " | " + survey.getName());
                        reviewDetailObjectDTO.setSurveyKoboId(survey.getIdCode());
                        reviewDetailObjectDTO.setSurveyType(survey.getType());
                        //#endregion

                        //#region Review Detail (Reply Information)
                        reviewDetailObjectDTO.setReplyKoboId(surveyToDo.getReply().getKoboIdResponse());

                        String submitter = surveyToDo.getReply().getSubmitterUser() != null ?
                            surveyToDo.getReply().getSubmitterUser().getFirstName() + " " + surveyToDo.getReply().getSubmitterUser().getLastName() : "";
                        reviewDetailObjectDTO.setReplySubmmitter(submitter);

                        String formattedDate = surveyToDo.getReply().getDate().format(formatter);
                        reviewDetailObjectDTO.setReplyDate(formattedDate);
                        reviewDetailObjectDTO.setReplyReviewComment(surveyToDo.getReply().getReviewComment());

                        //Step 3: Get all attachments linked to the Reply belongs to SurveyToDo
                        //#region Review Detail (Attachments Information)
                        List<ReviewDetailAttachmentGroupDTO> attachments = new ArrayList();
                        List<ReplyAttachmentProjection> attachmentsDB = replyAttachmentRepository.findAttachmentsByReply(surveyToDo.getReply().getId());
                        if (attachmentsDB != null) {
                            attachments = groupAttachmentsByQuestionLabel(attachmentsDB);
                        }

                        reviewDetailObjectDTO.setAttachments(attachments);
                        //#endregion

                        //#endregion

                        // Step 4: Get the DataCollection survey linked to the DataAnalysis survey
                        SurveyToDo surveyDC = searchDataCollectionSurveyLinked(dataCollectionSurveys, surveyToDo.getLocatorId(), surveyToDo.getYear());
                        if (surveyDC != null) {
                            reviewDetailObjectDTO.setDataCollection_SurveyKoboId(surveyDC.getSurvey().getIdCode());
                            reviewDetailObjectDTO.setDataCollection_ReplyKoboId(surveyDC.getReply().getKoboIdResponse());
                            reviewDetailObjectDTO.setDataCollection_SurveyName(surveyDC.getYear() + " | " + surveyDC.getSurvey().getName());

                            dataCollectionSurveys.remove(surveyDC);
                        }
                        
                        details.add(reviewDetailObjectDTO);

                    } else if (survey.getType().equals(SurveyTypeConstants.DATA_COLLECTION)) {
                        dataCollectionSurveys.add(surveyToDo);
                    }
                }
            }

            
            for (ReviewDetailObjectDTO detail : details) {
                if (dataCollectionSurveys.size() > 0) {
                    if (detail.getDataCollection_SurveyKoboId() == null || detail.getDataCollection_SurveyKoboId().isEmpty()) {
                        SurveyToDo surveyDC = searchDataCollectionSurveyLinked(dataCollectionSurveys, detail.getLocatorId(), detail.getYear());
                        if (surveyDC != null) {
                            detail.setDataCollection_SurveyKoboId(surveyDC.getSurvey().getIdCode());
                            detail.setDataCollection_ReplyKoboId(surveyDC.getReply().getKoboIdResponse());
                            detail.setDataCollection_SurveyName(surveyDC.getYear() + " | " + surveyDC.getSurvey().getName());

                            dataCollectionSurveys.remove(surveyDC);
                        }
                    }                    
                } else break;
            }

            reviewHeaderObjectDTO.setDetails(details);

            resultList.add(reviewHeaderObjectDTO);
        }

        return resultList;
    }

    private SurveyToDo searchDataCollectionSurveyLinked(List<SurveyToDo> pDataCollectionSurveys, Integer pLocatorId, Integer pYear) {
        for (SurveyToDo surveyToDoDC : pDataCollectionSurveys) {
            if (surveyToDoDC.getLocatorId().equals(pLocatorId) && surveyToDoDC.getYear().equals(pYear)) {
                return surveyToDoDC;
            }
        }
        return null;
    }

    private List<ReviewDetailAttachmentGroupDTO> groupAttachmentsByQuestionLabel(List<ReplyAttachmentProjection> projections) {
        Map<String, ReviewDetailAttachmentGroupDTO> groupedByLabel = new HashMap<>();

        for (ReplyAttachmentProjection projection : projections) {
            String questionLabel = projection.getQuestionLabel();
            ReviewDetailAttachmentGroupDTO group = groupedByLabel.computeIfAbsent(questionLabel, ReviewDetailAttachmentGroupDTO::new);
            group.addFile(new ReviewDetailAttachmentGroupDTO.FileDTO(projection.getFilename(), projection.getUrl()));
        }

        return new ArrayList<>(groupedByLabel.values());
    }


    /**
     * Change the status of a SurveyToDo from Validation screen.
     *
     * @param pSurveyToDoId
     * @param pReviewComment
     * @param pUserReviewer
     * @param pNewStatus:    Approve or Reject
     * @return
     */
    @Transactional
    public ResponseDTO changeSurveyToDoStatus(Long pSurveyToDoId, String pReviewComment, String pUserReviewer, String pNewStatus) {
        ResponseDTO response;
        SurveyToDo surveyToDo = surveyToDoRepository.findById(pSurveyToDoId).orElse(null);

        if (surveyToDo == null) {
            response = new ResponseDTO("SurveyToDo not found with id #" + pSurveyToDoId, null, true);
            return response;
        } else {
            if (!SurveyToDoStatusConstants.ALL_STATES.contains(pNewStatus)) {
                response = new ResponseDTO("Invalid status: " + pNewStatus, null, true);
                return response;
            }

            List<String> validStates = Arrays.asList(SurveyToDoStatusConstants.ANSWERED, SurveyToDoStatusConstants.RE_ANSWERED);
            if (!validStates.contains(surveyToDo.getStatus())) {
                response = new ResponseDTO("SurveyToDo status must be ANSWERED or RE_ANSWERED to be approved or rejected", null, true);
                return response;
            }

            Reply reply = surveyToDo.getReply();
            if (reply == null) {
                response = new ResponseDTO("Reply not found in SurveyToDo #" + pSurveyToDoId, null, true);
                return response;
            } else {
                User user = userRepository.findOneByLogin(pUserReviewer).orElse(null);
                if (user == null) {
                    response = new ResponseDTO("User not found with username: " + pUserReviewer, null, true);
                    return response;
                } else {
                    surveyToDo.setStatus(pNewStatus);
                    String newComment = "";
                    if (reply.getReviewComment() != null && !reply.getReviewComment().isEmpty() && pReviewComment != null && !pReviewComment.isEmpty()) {
                        newComment = reply.getReviewComment() + "<br /><br />    ----------------------------------------------  <br />";
                        newComment += " --- New review comment at " + LocalDate.now().toString() + "---";
                        newComment += "<br />    ----------------------------------------------  <br /><br />" + pReviewComment;
                    } else if (pReviewComment != null && !pReviewComment.isEmpty()) newComment = pReviewComment;
                    
                    reply.setReviewComment(newComment);
                    reply.setReviewUser(user);
                    reply.setReviewDate(LocalDate.now());

                    try {
                        replyRepository.save(reply);
                        surveyToDo.setReply(reply);
                        surveyToDoRepository.save(surveyToDo);

                        response = new ResponseDTO("SurveyToDo status changed to: " + pNewStatus, null, false);
                    } catch (Exception e) {
                        response = new ResponseDTO("Error changing SurveyToDo status to: " + pNewStatus + ". | Exception: " + e.getMessage(), null, true);
                    }
                }
            }
        }

        return response;
    }

    public boolean existsByInstitutionSurveyAndYear(Institution institution, Survey survey, Integer year) {
        return surveyToDoRepository.findByInstitutionAndSurveyAndYear(institution, survey, year).isPresent();
    }

    /*
     * Check if a SurveyToDo DataCollection exists for a DataAnalysis survey with the same locatorId.
     */
    public boolean checkExistLocatorIdforDataAnalysisSurvey(SurveyToDo pToDo) {
        Pageable pageable = PageRequest.of(0, 1);
        List<SurveyToDo> results = surveyToDoRepository.findOneByFilters(pToDo.getInstitution().getId(), 
                                                            pToDo.getLocatorId(), 
                                                            pToDo.getYear(), 
                                                            SurveyTypeConstants.DATA_COLLECTION, 
                                                            pToDo.getSurvey().getSectionNumber(),
                                                            pageable);

        return !results.isEmpty();
    }


    public List<SurveyToDo> findAllByInstitutionIdWithFilters(Long pInstitutionId, Integer pYear, String pStatus, Integer pLocatorId, Long pSurveyId) {
        Specification<SurveyToDo> spec = Specification.where(SurveyToDoSpecification.belongsToInstitution(pInstitutionId));

        if (pYear != null) {
            spec = spec.and(SurveyToDoSpecification.hasYear(pYear));
        }

        if (pStatus != null) {
            spec = spec.and(SurveyToDoSpecification.hasStatus(pStatus));
        }

        if (pLocatorId != null) {
            spec = spec.and(SurveyToDoSpecification.hasLocatorId(pLocatorId));
        }

        if (pSurveyId != null) {
            spec = spec.and(SurveyToDoSpecification.hasSurveyId(pSurveyId));
        }

        Sort sort = Sort.by(Sort.Order.asc("year"))
                        .and(Sort.by(Sort.Order.asc("survey.sectionNumber")))
                        .and(Sort.by(Sort.Order.desc("survey.type")));

        return surveyToDoRepository.findAll(spec, sort);
    }

    public List<SurveyToDo> findOpenByInstitutionIdAndSurveyType(Long pInstitutionId, Integer pSurveySection, String pSurveyType) {
        return surveyToDoRepository.findOpenByInstitutionIdAndSurveyTypeAndSection(pInstitutionId, pSurveySection, pSurveyType, SurveyToDoStatusConstants.OPEN);
    }

    public List<SurveyToDo> findAllBySurvey(Long pSurveyId) {
        return surveyToDoRepository.findAllBySurvey(pSurveyId);
    }

    /**
     * Check if a SurveyToDo is available to be answered.
     * Rules:
     * - SurveyToDo must be in status PENDING
     * - If it is a DataCollection survey and Section 1, is available
     * - If it is a DataAnalysis survey, it must have a DataCollection survey linked and answered
     * - If it is a DataCollection survey and Section n > 1 , there must be a DataAnalysis survey with Section n-1 and answered, for same Institution and Year
     * @param pSurveyToDoId
     * @return
     * - 0: OK
     * - 1: DataCollection survey not found
     * - 2: DataAnalysis survey for previous section not found
     * - 404: Not Found
     * - 400: Bad Request: SurveyToDo is not in PENDING status
     */
    public int checkIsAvailableToBeAnswered(Long pSurveyToDoId) {
        SurveyToDo surveyToDo = surveyToDoRepository.findById(pSurveyToDoId).orElse(null);

        if (surveyToDo == null) {
            return 404; // Not Found
        } else if (!SurveyToDoStatusConstants.PENDING.equals(surveyToDo.getStatus())) {
            return 400; // Bad Request: SurveyToDo is not in PENDING status
        } else {
            if (surveyToDo.getSurvey().getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
                // Check if there is a DataCollection survey linked and answered
                List<SurveyToDo> surveyDC = surveyToDoRepository.findNotPendingByInstitutionIdAndYearAndSurveyTypeAndSectionAndLocatorId(
                    surveyToDo.getInstitution().getId(), 
                    surveyToDo.getYear(),
                    surveyToDo.getSurvey().getSectionNumber(), 
                    SurveyTypeConstants.DATA_COLLECTION,
                    surveyToDo.getLocatorId());

                if (surveyDC == null || surveyDC.isEmpty()) {
                    return 1; // DataCollection survey not found
                } else {
                    return 0; // OK
                }
            } else {
                // Is a DataCollection survey
                if (surveyToDo.getSurvey().getSectionNumber() == 1) {
                    return 0; // OK
                } else { 
                    // Is a survey section > 1
    
                    // Check if there is a DataAnalysis survey with Section n-1 and answered
                    List<SurveyToDo> surveyDA = surveyToDoRepository.findNotPendingByInstitutionIdAndYearAndSurveyTypeAndSection(
                        surveyToDo.getInstitution().getId(), 
                        surveyToDo.getYear(),
                        surveyToDo.getSurvey().getSectionNumber() - 1, 
                        SurveyTypeConstants.DATA_ANALYSIS_SCORING);

                    if (surveyDA == null || surveyDA.isEmpty()) {
                        return 2; // DataAnalysis survey for before section not found
                    } else {
                        return 0; // OK
                    }
                }
            }
        }
    }
}
