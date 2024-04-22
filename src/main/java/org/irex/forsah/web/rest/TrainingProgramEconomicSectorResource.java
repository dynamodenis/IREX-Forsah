package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.TrainingProgramEconomicSector;
import org.irex.forsah.repository.TrainingProgramEconomicSectorRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.TrainingProgramEconomicSector}.
 */
@RestController
@RequestMapping("/api/training-program-economic-sectors")
@Transactional
public class TrainingProgramEconomicSectorResource {

    private final Logger log = LoggerFactory.getLogger(TrainingProgramEconomicSectorResource.class);

    private static final String ENTITY_NAME = "trainingProgramEconomicSector";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final TrainingProgramEconomicSectorRepository trainingProgramEconomicSectorRepository;

    public TrainingProgramEconomicSectorResource(TrainingProgramEconomicSectorRepository trainingProgramEconomicSectorRepository) {
        this.trainingProgramEconomicSectorRepository = trainingProgramEconomicSectorRepository;
    }

    /**
     * {@code POST  /training-program-economic-sectors} : Create a new trainingProgramEconomicSector.
     *
     * @param trainingProgramEconomicSector the trainingProgramEconomicSector to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new trainingProgramEconomicSector, or with status {@code 400 (Bad Request)} if the trainingProgramEconomicSector has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<TrainingProgramEconomicSector> createTrainingProgramEconomicSector(
        @Valid @RequestBody TrainingProgramEconomicSector trainingProgramEconomicSector
    ) throws URISyntaxException {
        log.debug("REST request to save TrainingProgramEconomicSector : {}", trainingProgramEconomicSector);
        if (trainingProgramEconomicSector.getId() != null) {
            throw new BadRequestAlertException("A new trainingProgramEconomicSector cannot already have an ID", ENTITY_NAME, "idexists");
        }
        TrainingProgramEconomicSector result = trainingProgramEconomicSectorRepository.save(trainingProgramEconomicSector);
        return ResponseEntity
            .created(new URI("/api/training-program-economic-sectors/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /training-program-economic-sectors/:id} : Updates an existing trainingProgramEconomicSector.
     *
     * @param id the id of the trainingProgramEconomicSector to save.
     * @param trainingProgramEconomicSector the trainingProgramEconomicSector to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated trainingProgramEconomicSector,
     * or with status {@code 400 (Bad Request)} if the trainingProgramEconomicSector is not valid,
     * or with status {@code 500 (Internal Server Error)} if the trainingProgramEconomicSector couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<TrainingProgramEconomicSector> updateTrainingProgramEconomicSector(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody TrainingProgramEconomicSector trainingProgramEconomicSector
    ) throws URISyntaxException {
        log.debug("REST request to update TrainingProgramEconomicSector : {}, {}", id, trainingProgramEconomicSector);
        if (trainingProgramEconomicSector.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, trainingProgramEconomicSector.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!trainingProgramEconomicSectorRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        TrainingProgramEconomicSector result = trainingProgramEconomicSectorRepository.save(trainingProgramEconomicSector);
        return ResponseEntity
            .ok()
            .headers(
                HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, trainingProgramEconomicSector.getId().toString())
            )
            .body(result);
    }

    /**
     * {@code PATCH  /training-program-economic-sectors/:id} : Partial updates given fields of an existing trainingProgramEconomicSector, field will ignore if it is null
     *
     * @param id the id of the trainingProgramEconomicSector to save.
     * @param trainingProgramEconomicSector the trainingProgramEconomicSector to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated trainingProgramEconomicSector,
     * or with status {@code 400 (Bad Request)} if the trainingProgramEconomicSector is not valid,
     * or with status {@code 404 (Not Found)} if the trainingProgramEconomicSector is not found,
     * or with status {@code 500 (Internal Server Error)} if the trainingProgramEconomicSector couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<TrainingProgramEconomicSector> partialUpdateTrainingProgramEconomicSector(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody TrainingProgramEconomicSector trainingProgramEconomicSector
    ) throws URISyntaxException {
        log.debug("REST request to partial update TrainingProgramEconomicSector partially : {}, {}", id, trainingProgramEconomicSector);
        if (trainingProgramEconomicSector.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, trainingProgramEconomicSector.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!trainingProgramEconomicSectorRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<TrainingProgramEconomicSector> result = trainingProgramEconomicSectorRepository
            .findById(trainingProgramEconomicSector.getId())
            .map(existingTrainingProgramEconomicSector -> {
                if (trainingProgramEconomicSector.getName() != null) {
                    existingTrainingProgramEconomicSector.setName(trainingProgramEconomicSector.getName());
                }

                return existingTrainingProgramEconomicSector;
            })
            .map(trainingProgramEconomicSectorRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, trainingProgramEconomicSector.getId().toString())
        );
    }

    /**
     * {@code GET  /training-program-economic-sectors} : get all the trainingProgramEconomicSectors.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of trainingProgramEconomicSectors in body.
     */
    @GetMapping("")
    public List<TrainingProgramEconomicSector> getAllTrainingProgramEconomicSectors() {
        log.debug("REST request to get all TrainingProgramEconomicSectors");
        return trainingProgramEconomicSectorRepository.findAll();
    }

    /**
     * {@code GET  /training-program-economic-sectors/:id} : get the "id" trainingProgramEconomicSector.
     *
     * @param id the id of the trainingProgramEconomicSector to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the trainingProgramEconomicSector, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<TrainingProgramEconomicSector> getTrainingProgramEconomicSector(@PathVariable("id") Long id) {
        log.debug("REST request to get TrainingProgramEconomicSector : {}", id);
        Optional<TrainingProgramEconomicSector> trainingProgramEconomicSector = trainingProgramEconomicSectorRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(trainingProgramEconomicSector);
    }

    /**
     * {@code DELETE  /training-program-economic-sectors/:id} : delete the "id" trainingProgramEconomicSector.
     *
     * @param id the id of the trainingProgramEconomicSector to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteTrainingProgramEconomicSector(@PathVariable("id") Long id) {
        log.debug("REST request to delete TrainingProgramEconomicSector : {}", id);
        trainingProgramEconomicSectorRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
