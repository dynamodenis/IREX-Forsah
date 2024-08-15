package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.AvailableFacilitie;
import org.irex.forsah.repository.AvailableFacilitieRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.AvailableFacilitie}.
 */
@RestController
@RequestMapping("/api/available-facilities")
@Transactional
public class AvailableFacilitieResource {

    private final Logger log = LoggerFactory.getLogger(AvailableFacilitieResource.class);

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final AvailableFacilitieRepository availableFacilitieRepository;

    public AvailableFacilitieResource(AvailableFacilitieRepository availableFacilitieRepository) {
        this.availableFacilitieRepository = availableFacilitieRepository;
    }

    /**
     * {@code GET  /available-facilities} : get all the availableFacilities.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of availableFacilities in body.
     */
    @GetMapping("")
    public List<AvailableFacilitie> getAllAvailableFacilities() {
        log.debug("REST request to get all AvailableFacilities");
        return availableFacilitieRepository.findAll();
    }

    /**
     * {@code GET  /available-facilities/:id} : get the "id" availableFacilitie.
     *
     * @param id the id of the availableFacilitie to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the availableFacilitie, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<AvailableFacilitie> getAvailableFacilitie(@PathVariable("id") Long id) {
        log.debug("REST request to get AvailableFacilitie : {}", id);
        Optional<AvailableFacilitie> availableFacilitie = availableFacilitieRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(availableFacilitie);
    }
}
