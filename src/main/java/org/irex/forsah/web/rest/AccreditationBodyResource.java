package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.AccreditationBody;
import org.irex.forsah.repository.AccreditationBodyRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.AccreditationBody}.
 */
@RestController
@RequestMapping("/api/accreditation-bodies")
@Transactional
public class AccreditationBodyResource {

    private final Logger log = LoggerFactory.getLogger(AccreditationBodyResource.class);


    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final AccreditationBodyRepository accreditationBodyRepository;

    public AccreditationBodyResource(AccreditationBodyRepository accreditationBodyRepository) {
        this.accreditationBodyRepository = accreditationBodyRepository;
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

}
