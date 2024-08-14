package org.irex.forsah.web.rest;

import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.ReplyAttachment;
import org.irex.forsah.repository.ReplyAttachmentRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.ReplyAttachment}.
 */
@RestController
@RequestMapping("/api/reply-attachments")
@Transactional
public class ReplyAttachmentResource {

    private final Logger log = LoggerFactory.getLogger(ReplyAttachmentResource.class);

    private static final String ENTITY_NAME = "replyAttachment";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ReplyAttachmentRepository replyAttachmentRepository;

    public ReplyAttachmentResource(ReplyAttachmentRepository replyAttachmentRepository) {
        this.replyAttachmentRepository = replyAttachmentRepository;
    }

    // /**
    //  * {@code POST  /reply-attachments} : Create a new replyAttachment.
    //  *
    //  * @param replyAttachment the replyAttachment to create.
    //  * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new replyAttachment, or with status {@code 400 (Bad Request)} if the replyAttachment has already an ID.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PostMapping("")
    // public ResponseEntity<ReplyAttachment> createReplyAttachment(@RequestBody ReplyAttachment replyAttachment) throws URISyntaxException {
    //     log.debug("REST request to save ReplyAttachment : {}", replyAttachment);
    //     if (replyAttachment.getId() != null) {
    //         throw new BadRequestAlertException("A new replyAttachment cannot already have an ID", ENTITY_NAME, "idexists");
    //     }
    //     ReplyAttachment result = replyAttachmentRepository.save(replyAttachment);
    //     return ResponseEntity
    //         .created(new URI("/api/reply-attachments/" + result.getId()))
    //         .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PUT  /reply-attachments/:id} : Updates an existing replyAttachment.
    //  *
    //  * @param id the id of the replyAttachment to save.
    //  * @param replyAttachment the replyAttachment to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyAttachment,
    //  * or with status {@code 400 (Bad Request)} if the replyAttachment is not valid,
    //  * or with status {@code 500 (Internal Server Error)} if the replyAttachment couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PutMapping("/{id}")
    // public ResponseEntity<ReplyAttachment> updateReplyAttachment(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @RequestBody ReplyAttachment replyAttachment
    // ) throws URISyntaxException {
    //     log.debug("REST request to update ReplyAttachment : {}, {}", id, replyAttachment);
    //     if (replyAttachment.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, replyAttachment.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!replyAttachmentRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     ReplyAttachment result = replyAttachmentRepository.save(replyAttachment);
    //     return ResponseEntity
    //         .ok()
    //         .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyAttachment.getId().toString()))
    //         .body(result);
    // }

    // /**
    //  * {@code PATCH  /reply-attachments/:id} : Partial updates given fields of an existing replyAttachment, field will ignore if it is null
    //  *
    //  * @param id the id of the replyAttachment to save.
    //  * @param replyAttachment the replyAttachment to update.
    //  * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyAttachment,
    //  * or with status {@code 400 (Bad Request)} if the replyAttachment is not valid,
    //  * or with status {@code 404 (Not Found)} if the replyAttachment is not found,
    //  * or with status {@code 500 (Internal Server Error)} if the replyAttachment couldn't be updated.
    //  * @throws URISyntaxException if the Location URI syntax is incorrect.
    //  */
    // @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    // public ResponseEntity<ReplyAttachment> partialUpdateReplyAttachment(
    //     @PathVariable(value = "id", required = false) final Long id,
    //     @RequestBody ReplyAttachment replyAttachment
    // ) throws URISyntaxException {
    //     log.debug("REST request to partial update ReplyAttachment partially : {}, {}", id, replyAttachment);
    //     if (replyAttachment.getId() == null) {
    //         throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
    //     }
    //     if (!Objects.equals(id, replyAttachment.getId())) {
    //         throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
    //     }

    //     if (!replyAttachmentRepository.existsById(id)) {
    //         throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
    //     }

    //     Optional<ReplyAttachment> result = replyAttachmentRepository
    //         .findById(replyAttachment.getId())
    //         .map(existingReplyAttachment -> {
    //             if (replyAttachment.getFileName() != null) {
    //                 existingReplyAttachment.setFileName(replyAttachment.getFileName());
    //             }
    //             if (replyAttachment.getUrl() != null) {
    //                 existingReplyAttachment.setUrl(replyAttachment.getUrl());
    //             }

    //             return existingReplyAttachment;
    //         })
    //         .map(replyAttachmentRepository::save);

    //     return ResponseUtil.wrapOrNotFound(
    //         result,
    //         HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyAttachment.getId().toString())
    //     );
    // }

    /**
     * {@code GET  /reply-attachments} : get all the replyAttachments.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of replyAttachments in body.
     */
    @GetMapping("")
    public List<ReplyAttachment> getAllReplyAttachments() {
        log.debug("REST request to get all ReplyAttachments");
        return replyAttachmentRepository.findAll();
    }

    /**
     * {@code GET  /reply-attachments/:id} : get the "id" replyAttachment.
     *
     * @param id the id of the replyAttachment to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the replyAttachment, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<ReplyAttachment> getReplyAttachment(@PathVariable("id") Long id) {
        log.debug("REST request to get ReplyAttachment : {}", id);
        Optional<ReplyAttachment> replyAttachment = replyAttachmentRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(replyAttachment);
    }

    // /**
    //  * {@code DELETE  /reply-attachments/:id} : delete the "id" replyAttachment.
    //  *
    //  * @param id the id of the replyAttachment to delete.
    //  * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
    //  */
    // @DeleteMapping("/{id}")
    // public ResponseEntity<Void> deleteReplyAttachment(@PathVariable("id") Long id) {
    //     log.debug("REST request to delete ReplyAttachment : {}", id);
    //     replyAttachmentRepository.deleteById(id);
    //     return ResponseEntity
    //         .noContent()
    //         .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
    //         .build();
    // }
}
