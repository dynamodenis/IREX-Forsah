package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.AccreditationBody;
import org.irex.forsah.repository.AccreditationBodyRepository;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.AccreditationBody}.
 */
@RestController
@RequestMapping("/api/accreditation-bodies")
@Transactional
public class AccreditationBodyResource {

    private final Logger log = LoggerFactory.getLogger(AccreditationBodyResource.class);

    private static final String ENTITY_NAME = "accreditationBody";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final AccreditationBodyRepository accreditationBodyRepository;

    public AccreditationBodyResource(AccreditationBodyRepository accreditationBodyRepository) {
        this.accreditationBodyRepository = accreditationBodyRepository;
    }

    /**
     * {@code POST  /accreditation-bodies} : Create a new accreditationBody.
     *
     * @param accreditationBody the accreditationBody to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new accreditationBody, or with status {@code 400 (Bad Request)} if the accreditationBody has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<AccreditationBody> createAccreditationBody(@Valid @RequestBody AccreditationBody accreditationBody)
        throws URISyntaxException {
        log.debug("REST request to save AccreditationBody : {}", accreditationBody);
        if (accreditationBody.getId() != null) {
            throw new BadRequestAlertException("A new accreditationBody cannot already have an ID", ENTITY_NAME, "idexists");
        }
        AccreditationBody result = accreditationBodyRepository.save(accreditationBody);
        return ResponseEntity
            .created(new URI("/api/accreditation-bodies/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /accreditation-bodies/:id} : Updates an existing accreditationBody.
     *
     * @param id the id of the accreditationBody to save.
     * @param accreditationBody the accreditationBody to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated accreditationBody,
     * or with status {@code 400 (Bad Request)} if the accreditationBody is not valid,
     * or with status {@code 500 (Internal Server Error)} if the accreditationBody couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<AccreditationBody> updateAccreditationBody(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody AccreditationBody accreditationBody
    ) throws URISyntaxException {
        log.debug("REST request to update AccreditationBody : {}, {}", id, accreditationBody);
        if (accreditationBody.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, accreditationBody.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!accreditationBodyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        AccreditationBody result = accreditationBodyRepository.save(accreditationBody);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, accreditationBody.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /accreditation-bodies/:id} : Partial updates given fields of an existing accreditationBody, field will ignore if it is null
     *
     * @param id the id of the accreditationBody to save.
     * @param accreditationBody the accreditationBody to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated accreditationBody,
     * or with status {@code 400 (Bad Request)} if the accreditationBody is not valid,
     * or with status {@code 404 (Not Found)} if the accreditationBody is not found,
     * or with status {@code 500 (Internal Server Error)} if the accreditationBody couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<AccreditationBody> partialUpdateAccreditationBody(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody AccreditationBody accreditationBody
    ) throws URISyntaxException {
        log.debug("REST request to partial update AccreditationBody partially : {}, {}", id, accreditationBody);
        if (accreditationBody.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, accreditationBody.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!accreditationBodyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<AccreditationBody> result = accreditationBodyRepository
            .findById(accreditationBody.getId())
            .map(existingAccreditationBody -> {
                if (accreditationBody.getName() != null) {
                    existingAccreditationBody.setName(accreditationBody.getName());
                }

                return existingAccreditationBody;
            })
            .map(accreditationBodyRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, accreditationBody.getId().toString())
        );
    }

    /**
     * {@code GET  /accreditation-bodies} : get all the accreditationBodies.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of accreditationBodies in body.
     */
    @GetMapping("")
    public List<AccreditationBody> getAllAccreditationBodies() {
        log.debug("REST request to get all AccreditationBodies");
        return accreditationBodyRepository.findAll();
    }

    /**
     * {@code GET  /accreditation-bodies/:id} : get the "id" accreditationBody.
     *
     * @param id the id of the accreditationBody to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the accreditationBody, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<AccreditationBody> getAccreditationBody(@PathVariable("id") Long id) {
        log.debug("REST request to get AccreditationBody : {}", id);
        Optional<AccreditationBody> accreditationBody = accreditationBodyRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(accreditationBody);
    }

    /**
     * {@code DELETE  /accreditation-bodies/:id} : delete the "id" accreditationBody.
     *
     * @param id the id of the accreditationBody to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteAccreditationBody(@PathVariable("id") Long id) {
        log.debug("REST request to delete AccreditationBody : {}", id);
        accreditationBodyRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
