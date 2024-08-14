package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.SurveyVersion}.
 */
@RestController
@RequestMapping("/api/survey-versions")
@Transactional
public class SurveyVersionResource {

    private final Logger log = LoggerFactory.getLogger(SurveyVersionResource.class);

    private static final String ENTITY_NAME = "surveyVersion";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final SurveyVersionRepository surveyVersionRepository;

    public SurveyVersionResource(SurveyVersionRepository surveyVersionRepository) {
        this.surveyVersionRepository = surveyVersionRepository;
    }

    // /**
    //  * {@code POST  /survey-versions} : Create a new surveyVersion.
    //  *
    //  * @param surveyVersion the surveyVersion to create.
    //  * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new surveyVersion, or with status {@code 400 (Bad Request)} if the surveyVersion has already an ID.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PostMapping("")
    // public ResponseEntity<SurveyVersion> createSurveyVersion(@Valid @RequestBody SurveyVersion surveyVersion) throws URISyntaxException {
    //     log.debug("REST request to save SurveyVersion : {}", surveyVersion);
    //     if (surveyVersion.getId() != null) {
    //         throw new BadRequestAlertException("A new surveyVersion cannot already have an ID", ENTITY_NAME, "idexists");
    //     }
    //     SurveyVersion result = surveyVersionRepository.save(surveyVersion);
    //     return ResponseEntity
    //         .created(new URI("/api/survey-versions/" + result.getId()))
    //         .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PUT  /survey-versions/:id} : Updates an existing surveyVersion.
    //  *
    //  * @param id the id of the surveyVersion to save.
    //  * @param surveyVersion the surveyVersion to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated surveyVersion,
    //  * or with status {@code 400 (Bad Request)} if the surveyVersion is not valid,
    //  * or with status {@code 500 (Internal Server Error)} if the surveyVersion couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PutMapping("/{id}")
    // public ResponseEntity<SurveyVersion> updateSurveyVersion(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @Valid @RequestBody SurveyVersion surveyVersion
    // ) throws URISyntaxException {
    //     log.debug("REST request to update SurveyVersion : {}, {}", id, surveyVersion);
    //     if (surveyVersion.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, surveyVersion.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!surveyVersionRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     SurveyVersion result = surveyVersionRepository.save(surveyVersion);
    //     return ResponseEntity
    //         .ok()
    //         .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, surveyVersion.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PATCH  /survey-versions/:id} : Partial updates given fields of an existing surveyVersion, field will ignore if it is null
    //  *
    //  * @param id the id of the surveyVersion to save.
    //  * @param surveyVersion the surveyVersion to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated surveyVersion,
    //  * or with status {@code 400 (Bad Request)} if the surveyVersion is not valid,
    //  * or with status {@code 404 (Not Found)} if the surveyVersion is not found,
    //  * or with status {@code 500 (Internal Server Error)} if the surveyVersion couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    // public ResponseEntity<SurveyVersion> partialUpdateSurveyVersion(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @NotNull @RequestBody SurveyVersion surveyVersion
    // ) throws URISyntaxException {
    //     log.debug("REST request to partial update SurveyVersion partially : {}, {}", id, surveyVersion);
    //     if (surveyVersion.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, surveyVersion.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!surveyVersionRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     Optional<SurveyVersion> result = surveyVersionRepository
    //         .findById(surveyVersion.getId())
    //         .map(existingSurveyVersion -> {
    //             if (surveyVersion.getVersion() != null) {
    //                 existingSurveyVersion.setVersion(surveyVersion.getVersion());
    //             }
    //             if (surveyVersion.getVersionDate() != null) {
    //                 existingSurveyVersion.setVersionDate(surveyVersion.getVersionDate());
    //             }

    //             return existingSurveyVersion;
    //         })
    //         .map(surveyVersionRepository::save);

    //     return ResponseUtil.wrapOrNotFound(
    //         result,
    //         HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, surveyVersion.getId().toString())
    //     );
    // }

    /**
     * {@code GET  /survey-versions} : get all the surveyVersions.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of surveyVersions in body.
     */
    @GetMapping("")
    public List<SurveyVersion> getAllSurveyVersions() {
        log.debug("REST request to get all SurveyVersions");
        return surveyVersionRepository.findAll();
    }

    /**
     * {@code GET  /survey-versions/:id} : get the "id" surveyVersion.
     *
     * @param id the id of the surveyVersion to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the surveyVersion, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<SurveyVersion> getSurveyVersion(@PathVariable("id") Long id) {
        log.debug("REST request to get SurveyVersion : {}", id);
        Optional<SurveyVersion> surveyVersion = surveyVersionRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(surveyVersion);
    }

    // /**
    //  * {@code DELETE  /survey-versions/:id} : delete the "id" surveyVersion.
    //  *
    //  * @param id the id of the surveyVersion to delete.
    //  * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
    //  */
    // @DeleteMapping("/{id}")
    // public ResponseEntity<Void> deleteSurveyVersion(@PathVariable("id") Long id) {
    //     log.debug("REST request to delete SurveyVersion : {}", id);
    //     surveyVersionRepository.deleteById(id);
    //     return ResponseEntity
    //         .noContent()
    //         .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
    //         .build();
    // }
}
