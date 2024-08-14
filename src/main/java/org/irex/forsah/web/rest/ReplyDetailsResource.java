package org.irex.forsah.web.rest;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.ResponseUtil;

/**
 * REST controller for managing {@link org.irex.forsah.domain.ReplyDetails}.
 */
@RestController
@RequestMapping("/api/reply-details")
@Transactional
public class ReplyDetailsResource {

    private final Logger log = LoggerFactory.getLogger(ReplyDetailsResource.class);

    private static final String ENTITY_NAME = "replyDetails";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ReplyDetailsRepository replyDetailsRepository;

    public ReplyDetailsResource(ReplyDetailsRepository replyDetailsRepository) {
        this.replyDetailsRepository = replyDetailsRepository;
    }

    // /**
    //  * {@code POST  /reply-details} : Create a new replyDetails.
    //  *
    //  * @param replyDetails the replyDetails to create.
    //  * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new replyDetails, or with status {@code 400 (Bad Request)} if the replyDetails has already an ID.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PostMapping("")
    // public ResponseEntity<ReplyDetails> createReplyDetails(@RequestBody ReplyDetails replyDetails) throws URISyntaxException {
    //     log.debug("REST request to save ReplyDetails : {}", replyDetails);
    //     if (replyDetails.getId() != null) {
    //         throw new BadRequestAlertException("A new replyDetails cannot already have an ID", ENTITY_NAME, "idexists");
    //     }
    //     ReplyDetails result = replyDetailsRepository.save(replyDetails);
    //     return ResponseEntity
    //         .created(new URI("/api/reply-details/" + result.getId()))
    //         .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PUT  /reply-details/:id} : Updates an existing replyDetails.
    //  *
    //  * @param id the id of the replyDetails to save.
    //  * @param replyDetails the replyDetails to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyDetails,
    //  * or with status {@code 400 (Bad Request)} if the replyDetails is not valid,
    //  * or with status {@code 500 (Internal Server Error)} if the replyDetails couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PutMapping("/{id}")
    // public ResponseEntity<ReplyDetails> updateReplyDetails(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @RequestBody ReplyDetails replyDetails
    // ) throws URISyntaxException {
    //     log.debug("REST request to update ReplyDetails : {}, {}", id, replyDetails);
    //     if (replyDetails.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, replyDetails.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!replyDetailsRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     ReplyDetails result = replyDetailsRepository.save(replyDetails);
    //     return ResponseEntity
    //         .ok()
    //         .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyDetails.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PATCH  /reply-details/:id} : Partial updates given fields of an existing replyDetails, field will ignore if it is null
    //  *
    //  * @param id the id of the replyDetails to save.
    //  * @param replyDetails the replyDetails to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyDetails,
    //  * or with status {@code 400 (Bad Request)} if the replyDetails is not valid,
    //  * or with status {@code 404 (Not Found)} if the replyDetails is not found,
    //  * or with status {@code 500 (Internal Server Error)} if the replyDetails couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    // public ResponseEntity<ReplyDetails> partialUpdateReplyDetails(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @RequestBody ReplyDetails replyDetails
    // ) throws URISyntaxException {
    //     log.debug("REST request to partial update ReplyDetails partially : {}, {}", id, replyDetails);
    //     if (replyDetails.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, replyDetails.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!replyDetailsRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     Optional<ReplyDetails> result = replyDetailsRepository
    //         .findById(replyDetails.getId())
    //         .map(existingReplyDetails -> {
    //             if (replyDetails.getReplyTxt() != null) {
    //                 existingReplyDetails.setReplyTxt(replyDetails.getReplyTxt());
    //             }
    //             if (replyDetails.getQuestionXPath() != null) {
    //                 existingReplyDetails.setQuestionXPath(replyDetails.getQuestionXPath());
    //             }

    //             return existingReplyDetails;
    //         })
    //         .map(replyDetailsRepository::save);

    //     return ResponseUtil.wrapOrNotFound(
    //         result,
    //         HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyDetails.getId().toString())
    //     );
    // }

    /**
     * {@code GET  /reply-details} : get all the replyDetails.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of replyDetails in body.
     */
    @GetMapping("")
    public List<ReplyDetails> getAllReplyDetails() {
        log.debug("REST request to get all ReplyDetails");
        return replyDetailsRepository.findAll();
    }

    /**
     * {@code GET  /reply-details/:id} : get the "id" replyDetails.
     *
     * @param id the id of the replyDetails to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the replyDetails, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<ReplyDetails> getReplyDetails(@PathVariable("id") Long id) {
        log.debug("REST request to get ReplyDetails : {}", id);
        Optional<ReplyDetails> replyDetails = replyDetailsRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(replyDetails);
    }

    // /**
    //  * {@code DELETE  /reply-details/:id} : delete the "id" replyDetails.
    //  *
    //  * @param id the id of the replyDetails to delete.
    //  * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
    //  */
    // @DeleteMapping("/{id}")
    // public ResponseEntity<Void> deleteReplyDetails(@PathVariable("id") Long id) {
    //     log.debug("REST request to delete ReplyDetails : {}", id);
    //     replyDetailsRepository.deleteById(id);
    //     return ResponseEntity
    //         .noContent()
    //         .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
    //         .build();
    // }
}
