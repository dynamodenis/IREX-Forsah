package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.Governorate;
import org.irex.forsah.repository.GovernorateRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.Governorate}.
 */
@RestController
@RequestMapping("/api/governorates")
@Transactional
public class GovernorateResource {

    private final Logger log = LoggerFactory.getLogger(GovernorateResource.class);

    private static final String ENTITY_NAME = "governorate";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final GovernorateRepository governorateRepository;

    public GovernorateResource(GovernorateRepository governorateRepository) {
        this.governorateRepository = governorateRepository;
    }

    /**
     * {@code POST  /governorates} : Create a new governorate.
     *
     * @param governorate the governorate to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new governorate, or with status {@code 400 (Bad Request)} if the governorate has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<Governorate> createGovernorate(@Valid @RequestBody Governorate governorate) throws URISyntaxException {
        log.debug("REST request to save Governorate : {}", governorate);
        if (governorate.getId() != null) {
            throw new BadRequestAlertException("A new governorate cannot already have an ID", ENTITY_NAME, "idexists");
        }
        Governorate result = governorateRepository.save(governorate);
        return ResponseEntity
            .created(new URI("/api/governorates/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /governorates/:id} : Updates an existing governorate.
     *
     * @param id the id of the governorate to save.
     * @param governorate the governorate to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated governorate,
     * or with status {@code 400 (Bad Request)} if the governorate is not valid,
     * or with status {@code 500 (Internal Server Error)} if the governorate couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<Governorate> updateGovernorate(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody Governorate governorate
    ) throws URISyntaxException {
        log.debug("REST request to update Governorate : {}, {}", id, governorate);
        if (governorate.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, governorate.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!governorateRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Governorate result = governorateRepository.save(governorate);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, governorate.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /governorates/:id} : Partial updates given fields of an existing governorate, field will ignore if it is null
     *
     * @param id the id of the governorate to save.
     * @param governorate the governorate to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated governorate,
     * or with status {@code 400 (Bad Request)} if the governorate is not valid,
     * or with status {@code 404 (Not Found)} if the governorate is not found,
     * or with status {@code 500 (Internal Server Error)} if the governorate couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<Governorate> partialUpdateGovernorate(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody Governorate governorate
    ) throws URISyntaxException {
        log.debug("REST request to partial update Governorate partially : {}, {}", id, governorate);
        if (governorate.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, governorate.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!governorateRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<Governorate> result = governorateRepository
            .findById(governorate.getId())
            .map(existingGovernorate -> {
                if (governorate.getName() != null) {
                    existingGovernorate.setName(governorate.getName());
                }

                return existingGovernorate;
            })
            .map(governorateRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, governorate.getId().toString())
        );
    }

    /**
     * {@code GET  /governorates} : get all the governorates.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of governorates in body.
     */
    @GetMapping("")
    public List<Governorate> getAllGovernorates() {
        log.debug("REST request to get all Governorates");
        return governorateRepository.findAll();
    }

    /**
     * {@code GET  /governorates/:id} : get the "id" governorate.
     *
     * @param id the id of the governorate to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the governorate, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<Governorate> getGovernorate(@PathVariable("id") Long id) {
        log.debug("REST request to get Governorate : {}", id);
        Optional<Governorate> governorate = governorateRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(governorate);
    }

    @GetMapping("/all-by-region/{id-region}")
    public List<Governorate> getAllByRegionGovernorate(@PathVariable("id-region") Long idRegion) {
        log.debug("REST request to get Governorate : {}", idRegion);
        List<Governorate> governorates = governorateRepository.findAllByRegionId(idRegion);
        return governorates;
    }

    /**
     * {@code DELETE  /governorates/:id} : delete the "id" governorate.
     *
     * @param id the id of the governorate to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteGovernorate(@PathVariable("id") Long id) {
        log.debug("REST request to delete Governorate : {}", id);
        governorateRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
