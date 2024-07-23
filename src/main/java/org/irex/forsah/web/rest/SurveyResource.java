package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.Comparator;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import java.util.stream.Collectors;

import org.irex.forsah.constants.SurveyIsNotDeleteableConstants;
import org.irex.forsah.constants.SurveyTypeConstants;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.UserRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.irex.forsah.service.SurveyService;
import org.irex.forsah.service.dto.KoboSurveyBasicDataDTO;
import org.irex.forsah.service.dto.SurveyDTO;
import org.irex.forsah.service.dto.SurveyDeleteableResponseDTO;
import org.irex.forsah.service.dto.SurveyItemListDTO;
import org.irex.forsah.service.dto.UserSurveyDTO;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.Survey}.
 */
@RestController
@RequestMapping("/api/surveys")
@Transactional
public class SurveyResource {

    private final Logger log = LoggerFactory.getLogger(SurveyResource.class);

    private static final String ENTITY_NAME = "survey";


    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final SurveyRepository surveyRepository;

    private final SurveyService surveyService;

    public SurveyResource(SurveyRepository surveyRepository,
                          SurveyService surveyService,
                          UserRepository userRepository) {
        this.surveyRepository = surveyRepository;
        this.surveyService = surveyService;

    }

    /**
     * {@code POST  /surveys} : Create a new survey.
     *
     * @param survey the survey to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new survey, or with status {@code 400 (Bad Request)} if the survey has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<Survey> createSurvey(@Valid @RequestBody Survey survey) throws URISyntaxException {
        log.debug("REST request to save Survey : {}", survey);
        if (survey.getId() != null) {
            throw new BadRequestAlertException("A new survey cannot already have an ID", ENTITY_NAME, "idexists");
        }
        if (survey.getType() == null || survey.getType().isEmpty()) {
            throw new BadRequestAlertException("Type cannot be empty", ENTITY_NAME, "type.null");
        } else if (!survey.getType().equals(SurveyTypeConstants.DATA_COLLECTION) && !survey.getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
            throw new BadRequestAlertException("Invalid type", ENTITY_NAME, "type.invalid");
        }
        Survey result = surveyRepository.save(survey);
        return ResponseEntity
            .created(new URI("/api/surveys/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /surveys/:id} : Updates an existing survey.
     *
     * @param id the id of the survey to save.
     * @param survey the survey to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated survey,
     * or with status {@code 400 (Bad Request)} if the survey is not valid,
     * or with status {@code 500 (Internal Server Error)} if the survey couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<Survey> updateSurvey(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody Survey survey
    ) throws URISyntaxException {
        if (survey.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, survey.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }
        if (!surveyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }
        if (survey.getType() == null || survey.getType().isEmpty()) {
            throw new BadRequestAlertException("Type cannot be empty", ENTITY_NAME, "type.null");
        } else if (!survey.getType().equals(SurveyTypeConstants.DATA_COLLECTION) && !survey.getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
            throw new BadRequestAlertException("Invalid type", ENTITY_NAME, "type.invalid");
        }

        Survey result = surveyRepository.save(survey);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createAlert(applicationName, "irexForsahApp.survey.updated", survey.getName()))
            .body(result);
    }

    /**
     * {@code PATCH  /surveys/:id} : Partial updates given fields of an existing survey, field will ignore if it is null
     *
     * @param id the id of the survey to save.
     * @param survey the survey to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated survey,
     * or with status {@code 400 (Bad Request)} if the survey is not valid,
     * or with status {@code 404 (Not Found)} if the survey is not found,
     * or with status {@code 500 (Internal Server Error)} if the survey couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<Survey> partialUpdateSurvey(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody Survey survey
    ) throws URISyntaxException {
        log.debug("REST request to partial update Survey partially : {}, {}", id, survey);
        if (survey.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, survey.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!surveyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }
        if (survey.getType() != null && survey.getType().isEmpty() == false &&
            !survey.getType().equals(SurveyTypeConstants.DATA_COLLECTION) && !survey.getType().equals(SurveyTypeConstants.DATA_ANALYSIS_SCORING)) {
            throw new BadRequestAlertException("Invalid type", ENTITY_NAME, "type.invalid");
        }

        Optional<Survey> result = surveyRepository
            .findById(survey.getId())
            .map(existingSurvey -> {
                if (survey.getIdCode() != null) {
                    existingSurvey.setIdCode(survey.getIdCode());
                }
                if (survey.getPublicLink() != null) {
                    existingSurvey.setPublicLink(survey.getPublicLink());
                }
                if (survey.getName() != null) {
                    existingSurvey.setName(survey.getName());
                }
                if (survey.getType() != null) {
                    existingSurvey.setType(survey.getType());
                }

                return existingSurvey;
            })
            .map(surveyRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, survey.getId().toString())
        );
    }

    /**
     * {@code GET  /surveys} : get all the surveys.
     *
     * @param eagerload flag to eager load entities from relationships (This is applicable for many-to-many).
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of surveys in body.
     */
    @GetMapping("")
    public List<SurveyItemListDTO> getAllSurveys(@RequestParam(name = "eagerload", required = false, defaultValue = "true") boolean eagerload) {
        log.debug("REST request to get all Surveys");
        List<SurveyItemListDTO> surveys = surveyService.getAllSurveysList();

        surveys = surveys.stream().sorted(
            Comparator.comparing(SurveyItemListDTO::isActivated, Comparator.nullsLast(Comparator.reverseOrder()))
            .thenComparing(Comparator.comparing(SurveyItemListDTO::getSectionNumber, Comparator.nullsLast(Comparator.naturalOrder())))
            .thenComparing(Comparator.comparing(SurveyItemListDTO::getType, Comparator.nullsLast(Comparator.reverseOrder())))
        ).collect(Collectors.toList());

        return surveys;
    }

    /**
     * {@code GET  /surveys/:id} : get the "id" survey.
     *
     * @param id the id of the survey to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the survey, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<SurveyDTO> getSurvey(@PathVariable("id") Long id) {
        log.debug("REST request to get Survey : {}", id);
        SurveyDTO survey = surveyService.getOneById(id);
        Optional<SurveyDTO> optionalSurvey = Optional.ofNullable(survey);
        return ResponseUtil.wrapOrNotFound(optionalSurvey);
    }



    /**
     * {@code DELETE  /surveys/:id} : delete the "id" survey.
     *
     * @param id the id of the survey to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasAnyAuthority('" + AuthoritiesConstants.ADMIN + "', '" + AuthoritiesConstants.IREX_ADMIN + "')")
    public ResponseEntity<SurveyDeleteableResponseDTO> deleteSurvey(@PathVariable("id") Long id) {
        log.debug("REST request to delete Survey : {}", id);
        SurveyDeleteableResponseDTO checkIsDeleteable = surveyService.isDeletable(id);
        Boolean isDeletable = checkIsDeleteable.getIsDeleteable();
        if (isDeletable || checkIsDeleteable.getReasonCode() == SurveyIsNotDeleteableConstants.HAVE_TODOS_PENDING) {
            try {
                surveyService.deleteSurvey(id);
            } catch (Exception e) {
                throw e;
            }
            return ResponseEntity
                .noContent()
                .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
                .build();
        } else {
            return ResponseEntity.badRequest().body(surveyService.isDeletable(id));
        }        
    }


    /**
     * {@code GET  /sync-all} : Sync all surveys from Kobo's server.
     * @return
     */
    @GetMapping("/sync-all")
    public List<KoboSurveyBasicDataDTO> syncAllSurveys() {
        log.debug("REST request to sync all Surveys from Kobo's server");
        return surveyService.syncAllSurveys();
    }

    @GetMapping("/all-by-institution-id/{pInstitutionId}")
    public List<Survey> getAllSurveysByInstitution(@PathVariable("pInstitutionId") Integer pInstitutionId) {
        log.debug("REST request to get all Surveys by Institution Id : {}", pInstitutionId);
        return surveyRepository.findAllByInstitutionId(pInstitutionId);
    }

    @GetMapping("/all-by-institution-id-and-type/{pInstitutionId}/{pType}")
    public List<Survey> getAllSurveysByInstitutionAndType(@PathVariable("pInstitutionId") Integer pInstitutionId, @PathVariable("pType") String pType) {
        log.debug("REST request to get all Surveys by Institution Id : {} and Type : {}", pInstitutionId, pType);
        return surveyRepository.findAllByInstitutionIdAndType(pInstitutionId, pType);
    }

    @GetMapping("/usersSurveys/{login}")
    public ResponseEntity<List<UserSurveyDTO>> getSurveysByUser(@PathVariable String login) {
        log.debug("REST request to get Surveys for User : {}", login);
         List<UserSurveyDTO> surveys = surveyService.getSurveysByUser(login);
         return ResponseEntity.ok().body(surveys);
    }


    @GetMapping("/all-types")
    public List<String> getAllTypes() {
        return surveyService.getAllTypes();
    }

    @GetMapping("/is-deleteable/{id}")
    public ResponseEntity<SurveyDeleteableResponseDTO> checkSurveyDeleteable(@PathVariable("id") Long id) {
        Optional<Survey> survey = surveyRepository.findById(id);
        if (survey.isPresent()) {
            return ResponseEntity.ok().body(surveyService.isDeletable(id));
        } else {
            return ResponseEntity.notFound().build();
        }
    }
}
