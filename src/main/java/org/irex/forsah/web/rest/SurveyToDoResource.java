package org.irex.forsah.web.rest;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Optional;

import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.constants.SurveyTypeConstants;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.service.SurveyToDoService;
import org.irex.forsah.service.dto.ResponseDTO;
import org.irex.forsah.service.dto.ReviewHeaderObjectDTO;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.SurveyToDo}.
 */
@RestController
@RequestMapping("/api/survey-to-dos")
@Transactional
public class SurveyToDoResource {

    private final Logger log = LoggerFactory.getLogger(SurveyToDoResource.class);

    private static final String ENTITY_NAME = "surveyToDo";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    @Value("${spring.underTest}")
    private Boolean underTest;

    private final SurveyToDoRepository surveyToDoRepository;
    private final SurveyToDoService surveyToDoService;
    private final UserRepository userRepository;

    public SurveyToDoResource(SurveyToDoRepository surveyToDoRepository,
                                SurveyToDoService surveyToDoService,
                                UserRepository userRepository) {
        this.surveyToDoRepository = surveyToDoRepository;
        this.surveyToDoService = surveyToDoService;
        this.userRepository = userRepository;
    }

    /**
     * {@code POST  /survey-to-dos} : Create a new surveyToDo.
     *
     * @param surveyToDo the surveyToDo to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new surveyToDo, or with status {@code 400 (Bad Request)} if the surveyToDo has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<SurveyToDo> createSurveyToDo(@Valid @RequestBody SurveyToDo surveyToDo) throws URISyntaxException {
        log.debug("REST request to save SurveyToDo : {}", surveyToDo);
        if (surveyToDo.getId() != null) {
            throw new BadRequestAlertException("A new surveyToDo cannot already have an ID", ENTITY_NAME, "idexists");
        }
        if (surveyToDoService.existsByInstitutionSurveyAndYear(surveyToDo.getInstitution(), surveyToDo.getSurvey(), surveyToDo.getYear())) {
            throw new BadRequestAlertException("A SurveyToDo already exists", ENTITY_NAME, "surveyToDo.existsWithInstitutionSurveyAndYear");
        }
        if (surveyToDo.getLocatorId() == null) {
            throw new BadRequestAlertException("LocatorId is required for Data Analysis Scoring", ENTITY_NAME, "surveyToDo.locatorId.required");
        }


        // Check locatorId reference for Data Analysis Scoring
        if (!isUnderTesting()) {
            if (surveyToDo.getSurvey().getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
                if (surveyToDoService.checkExistLocatorIdforDataAnalysisSurvey(surveyToDo) == false) {
                    throw new BadRequestAlertException("Incorrect locatorId liked", ENTITY_NAME, "surveyToDo.incorrectLocatorId.linked");
                }            
            }
        }

        SurveyToDo result = surveyToDoRepository.save(surveyToDo);
        String entityLink = surveyToDoService.buildLink(result);
        result.setLink(entityLink);
        result = surveyToDoRepository.save(result);
        return ResponseEntity
            .created(new URI("/api/survey-to-dos/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /survey-to-dos/:id} : Updates an existing surveyToDo.
     *
     * @param id the id of the surveyToDo to save.
     * @param surveyToDo the surveyToDo to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated surveyToDo,
     * or with status {@code 400 (Bad Request)} if the surveyToDo is not valid,
     * or with status {@code 500 (Internal Server Error)} if the surveyToDo couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<SurveyToDo> updateSurveyToDo(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody SurveyToDo surveyToDo
    ) throws URISyntaxException {
        log.debug("REST request to update SurveyToDo : {}, {}", id, surveyToDo);
        if (surveyToDo.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, surveyToDo.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!surveyToDoRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<SurveyToDo> existingSurveyToDo = surveyToDoRepository.findById(id);
        if (existingSurveyToDo.isPresent() && !Objects.equals(existingSurveyToDo.orElseThrow().getYear(), surveyToDo.getYear())) {
            if (surveyToDoService.existsByInstitutionSurveyAndYear(surveyToDo.getInstitution(), surveyToDo.getSurvey(), surveyToDo.getYear())) {
                throw new BadRequestAlertException("A SurveyToDo already exists", ENTITY_NAME, "surveyToDo.existsWithInstitutionSurveyAndYear");
            }
        }

        if (surveyToDo.getLocatorId() == null) {
            throw new BadRequestAlertException("LocatorId is required for Data Analysis Scoring", ENTITY_NAME, "surveyToDo.locatorId.required");
        }

        // Check locatorId reference for Data Analysis Scoring
        if (!isUnderTesting()) {
            if (surveyToDo.getSurvey().getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
                if (surveyToDoService.checkExistLocatorIdforDataAnalysisSurvey(surveyToDo) == false) {
                    throw new BadRequestAlertException("Incorrect locatorId liked", ENTITY_NAME, "surveyToDo.incorrectLocatorId.linked");
                }            
            }
        }

        String entityLink = surveyToDoService.buildLink(surveyToDo);
        surveyToDo.setLink(entityLink);
        SurveyToDo result = surveyToDoRepository.save(surveyToDo);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, surveyToDo.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /survey-to-dos/:id} : Partial updates given fields of an existing surveyToDo, field will ignore if it is null
     *
     * @param id the id of the surveyToDo to save.
     * @param surveyToDo the surveyToDo to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated surveyToDo,
     * or with status {@code 400 (Bad Request)} if the surveyToDo is not valid,
     * or with status {@code 404 (Not Found)} if the surveyToDo is not found,
     * or with status {@code 500 (Internal Server Error)} if the surveyToDo couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<SurveyToDo> partialUpdateSurveyToDo(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody SurveyToDo surveyToDo
    ) throws URISyntaxException {
        log.debug("REST request to partial update SurveyToDo partially : {}, {}", id, surveyToDo);
        if (surveyToDo.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, surveyToDo.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!surveyToDoRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<SurveyToDo> result = surveyToDoRepository
            .findById(surveyToDo.getId())
            .map(existingSurveyToDo -> {
                if (surveyToDo.getStatus() != null) {
                    existingSurveyToDo.setStatus(surveyToDo.getStatus());
                }
                if (surveyToDo.getLink() != null) {
                    existingSurveyToDo.setLink(surveyToDo.getLink());
                }
                if (surveyToDo.getLocatorId() != null) {
                    existingSurveyToDo.setLocatorId(surveyToDo.getLocatorId());
                }
                if (surveyToDo.getComment() != null) {
                    existingSurveyToDo.setComment(surveyToDo.getComment());
                }

                return existingSurveyToDo;
            })
            .map(surveyToDoRepository::save);

        String entityLink = surveyToDoService.buildLink(result.orElse(surveyToDo));
        result.orElse(surveyToDo).setLink(entityLink);
        surveyToDoRepository.save(result.orElse(surveyToDo));

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, surveyToDo.getId().toString())
        );
    }

    /**
     * {@code GET  /survey-to-dos} : get all the surveyToDos.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of surveyToDos in body.
     */
    @GetMapping("")
    public List<SurveyToDo> getAllSurveyToDos() {
        log.debug("REST request to get all SurveyToDos");
        return surveyToDoRepository.findAll();
    }

    /**
     * Get all the surveyToDos by Institution Id.
     *
     * @param institutionId
     * @return
     */
    @GetMapping("/all-by-institution/{institutionId}")
    public ResponseEntity<List<SurveyToDo>> getAllSurveysToDo(
        @PathVariable("institutionId") Long institutionId,
        @RequestParam(required = false) Integer year,
        @RequestParam(required = false) String status,
        @RequestParam(required = false) Integer locatorId,
        @RequestParam(required = false) Long surveyId) {
        
        List<SurveyToDo> surveys = surveyToDoService.findAllByInstitutionIdWithFilters(institutionId, year, status, locatorId, surveyId);
        return ResponseEntity.ok().body(surveys);
    }

    @GetMapping("/open-by-institution/{institutionId}/{surveyType}")
    public ResponseEntity<List<SurveyToDo>> findOpenByInstitutionIdAndSurveyType(
        @PathVariable("institutionId") Long institutionId,
        @PathVariable("surveyType") String surveyType,
        @RequestParam(required = true) Integer surveySection
    ) {
        List<SurveyToDo> surveys = surveyToDoService.findOpenByInstitutionIdAndSurveyType(institutionId, surveySection, surveyType);
        return ResponseEntity.ok().body(surveys);
    }


    /**
     * {@code GET  /survey-to-dos/:id} : get the "id" surveyToDo.
     *
     * @param id the id of the surveyToDo to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the surveyToDo, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<SurveyToDo> getSurveyToDo(@PathVariable("id") Long id) {
        log.debug("REST request to get SurveyToDo : {}", id);
        Optional<SurveyToDo> surveyToDo = surveyToDoRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(surveyToDo);
    }

    /**
     * {@code DELETE  /survey-to-dos/:id} : delete the "id" surveyToDo.
     *
     * @param id the id of the surveyToDo to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteSurveyToDo(@PathVariable("id") Long id) {
        log.debug("REST request to delete SurveyToDo : {}", id);
        surveyToDoRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }

    /**
     * Get all the status of SurveyToDo.
     * @return List<String> of all status.
     */
    @GetMapping("/all-states")
    public List<String> getAllStates() {
        return surveyToDoService.getAllStates();
    }

    /**
     * Generate new locator id.
     * @return int
     */
    @GetMapping("/generate-new-locator-id")
    public int generateNewLocatorId() {
        return surveyToDoService.generateNewLocatorId();
    }


    /**
     * Get all the surveyToDos ready to be reviewed filtering by user logged with his institutions linked.
     * @param todoYear: Integer
     * @param replyDate: LocalDate with format MM-dd-yyyy
     * @return List<ReviewHeaderObjectDTO>
     */
    @GetMapping("/all-to-review")
    public List<ReviewHeaderObjectDTO> getAllToReview(
        @RequestParam(required = false) Integer todoYear,
        @RequestParam(required = false) @DateTimeFormat(pattern = "MM-dd-yyyy") LocalDate replyDateFrom,
        @RequestParam(required = false) @DateTimeFormat(pattern = "MM-dd-yyyy") LocalDate replyDateTo,
        @RequestParam(required = false) String states,
        HttpServletRequest request) {
        String userLogged = request.getRemoteUser();
        User user = userRepository.findOneByLogin(userLogged).orElse(null);
        if (user == null) {
            return new ArrayList<>();
        }
        return surveyToDoService.getSurveyToDoForReview(user.getId(), replyDateFrom, replyDateTo, todoYear, states);
    }

    @PatchMapping(value = "/approve/{id}")
    public ResponseDTO approveSurveyToDo (
        @PathVariable(value = "id", required = true) final Long id,
        @RequestBody Reply replyWithComment,
        HttpServletRequest request
    ) throws URISyntaxException {
        String userLogged = request.getRemoteUser();
        return surveyToDoService.changeSurveyToDoStatus(id, replyWithComment.getReviewComment(), userLogged , SurveyToDoStatusConstants.APPROVED);
    }

    @PatchMapping(value = "/reject/{id}")
    public ResponseDTO rejectSurveyToDo (
        @PathVariable(value = "id", required = true) final Long id,
        @RequestBody Reply replyWithComment,
        HttpServletRequest request
    ) throws URISyntaxException {
        String userLogged = request.getRemoteUser();
        return surveyToDoService.changeSurveyToDoStatus(id, replyWithComment.getReviewComment(), userLogged , SurveyToDoStatusConstants.REJECTED);
    }

    @GetMapping("/check-is-available-to-be-answered/{id}")
    public ResponseEntity<ResponseDTO> checkIsAvailableToBeAnswered(@PathVariable("id") Long id) {
        int result = surveyToDoService.checkIsAvailableToBeAnswered(id);
        return ResponseEntity.ok().body(new ResponseDTO("", result, (result > 0)));
    }


    public boolean isUnderTesting() {
        if (underTest == null) {
            return false;
        }
        return underTest;
    }
}
