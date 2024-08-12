package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.ProgramLevel;
import org.irex.forsah.repository.ProgramLevelRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.ProgramLevel}.
 */
@RestController
@RequestMapping("/api/program-levels")
@Transactional
public class ProgramLevelResource {

    private final Logger log = LoggerFactory.getLogger(ProgramLevelResource.class);

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ProgramLevelRepository programLevelRepository;

    public ProgramLevelResource(ProgramLevelRepository programLevelRepository) {
        this.programLevelRepository = programLevelRepository;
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
}
