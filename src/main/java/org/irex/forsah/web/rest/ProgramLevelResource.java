package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.ProgramLevel;
import org.irex.forsah.repository.ProgramLevelRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.ProgramLevel}.
 */
@RestController
@RequestMapping("/api/program-levels")
@Transactional
public class ProgramLevelResource {

    private final Logger log = LoggerFactory.getLogger(ProgramLevelResource.class);

    private static final String ENTITY_NAME = "programLevel";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ProgramLevelRepository programLevelRepository;

    public ProgramLevelResource(ProgramLevelRepository programLevelRepository) {
        this.programLevelRepository = programLevelRepository;
    }

    /**
     * {@code POST  /program-levels} : Create a new programLevel.
     *
     * @param programLevel the programLevel to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new programLevel, or with status {@code 400 (Bad Request)} if the programLevel has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<ProgramLevel> createProgramLevel(@Valid @RequestBody ProgramLevel programLevel) throws URISyntaxException {
        log.debug("REST request to save ProgramLevel : {}", programLevel);
        if (programLevel.getId() != null) {
            throw new BadRequestAlertException("A new programLevel cannot already have an ID", ENTITY_NAME, "idexists");
        }
        ProgramLevel result = programLevelRepository.save(programLevel);
        return ResponseEntity
            .created(new URI("/api/program-levels/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /program-levels/:id} : Updates an existing programLevel.
     *
     * @param id the id of the programLevel to save.
     * @param programLevel the programLevel to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated programLevel,
     * or with status {@code 400 (Bad Request)} if the programLevel is not valid,
     * or with status {@code 500 (Internal Server Error)} if the programLevel couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<ProgramLevel> updateProgramLevel(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody ProgramLevel programLevel
    ) throws URISyntaxException {
        log.debug("REST request to update ProgramLevel : {}, {}", id, programLevel);
        if (programLevel.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, programLevel.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!programLevelRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        ProgramLevel result = programLevelRepository.save(programLevel);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, programLevel.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /program-levels/:id} : Partial updates given fields of an existing programLevel, field will ignore if it is null
     *
     * @param id the id of the programLevel to save.
     * @param programLevel the programLevel to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated programLevel,
     * or with status {@code 400 (Bad Request)} if the programLevel is not valid,
     * or with status {@code 404 (Not Found)} if the programLevel is not found,
     * or with status {@code 500 (Internal Server Error)} if the programLevel couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<ProgramLevel> partialUpdateProgramLevel(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody ProgramLevel programLevel
    ) throws URISyntaxException {
        log.debug("REST request to partial update ProgramLevel partially : {}, {}", id, programLevel);
        if (programLevel.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, programLevel.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!programLevelRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<ProgramLevel> result = programLevelRepository
            .findById(programLevel.getId())
            .map(existingProgramLevel -> {
                if (programLevel.getName() != null) {
                    existingProgramLevel.setName(programLevel.getName());
                }

                return existingProgramLevel;
            })
            .map(programLevelRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, programLevel.getId().toString())
        );
    }

    /**
     * {@code GET  /program-levels} : get all the programLevels.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of programLevels in body.
     */
    @GetMapping("")
    public List<ProgramLevel> getAllProgramLevels() {
        log.debug("REST request to get all ProgramLevels");
        return programLevelRepository.findAll();
    }

    /**
     * {@code GET  /program-levels/:id} : get the "id" programLevel.
     *
     * @param id the id of the programLevel to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the programLevel, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<ProgramLevel> getProgramLevel(@PathVariable("id") Long id) {
        log.debug("REST request to get ProgramLevel : {}", id);
        Optional<ProgramLevel> programLevel = programLevelRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(programLevel);
    }

    /**
     * {@code DELETE  /program-levels/:id} : delete the "id" programLevel.
     *
     * @param id the id of the programLevel to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteProgramLevel(@PathVariable("id") Long id) {
        log.debug("REST request to delete ProgramLevel : {}", id);
        programLevelRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
