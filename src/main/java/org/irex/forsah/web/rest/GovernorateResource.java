package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Governorate;
import org.irex.forsah.repository.GovernorateRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.Governorate}.
 */
@RestController
@RequestMapping("/api/governorates")
@Transactional
public class GovernorateResource {

    private final Logger log = LoggerFactory.getLogger(GovernorateResource.class);

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final GovernorateRepository governorateRepository;

    public GovernorateResource(GovernorateRepository governorateRepository) {
        this.governorateRepository = governorateRepository;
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
}
