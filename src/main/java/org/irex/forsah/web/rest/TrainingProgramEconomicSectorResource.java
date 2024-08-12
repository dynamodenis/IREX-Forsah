package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.TrainingProgramEconomicSector;
import org.irex.forsah.repository.TrainingProgramEconomicSectorRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.TrainingProgramEconomicSector}.
 */
@RestController
@RequestMapping("/api/training-program-economic-sectors")
@Transactional
public class TrainingProgramEconomicSectorResource {

    private final Logger log = LoggerFactory.getLogger(TrainingProgramEconomicSectorResource.class);

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final TrainingProgramEconomicSectorRepository trainingProgramEconomicSectorRepository;

    public TrainingProgramEconomicSectorResource(TrainingProgramEconomicSectorRepository trainingProgramEconomicSectorRepository) {
        this.trainingProgramEconomicSectorRepository = trainingProgramEconomicSectorRepository;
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
}
