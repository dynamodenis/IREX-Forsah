package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.ArrayList;
import java.util.Map;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.service.ReplyService;
import org.irex.forsah.web.rest.errors.BadRequestAlertException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.ResponseEntity;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import tech.jhipster.web.util.HeaderUtil;
import tech.jhipster.web.util.ResponseUtil;

import org.irex.forsah.service.dto.KoboAttachmentDTO;
import org.irex.forsah.service.dto.ReplyFromKoboDTO;

/**
 * REST controller for managing {@link org.irex.forsah.domain.Reply}.
 */
@RestController
@RequestMapping("/api/replies")
@Transactional
public class ReplyResource {

    private final Logger log = LoggerFactory.getLogger(ReplyResource.class);

    private static final String ENTITY_NAME = "reply";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ReplyRepository replyRepository;
    private final ReplyService replyService;

    public ReplyResource(ReplyRepository replyRepository, ReplyService replyService) {
        this.replyRepository = replyRepository;
        this.replyService = replyService;
    }

    /**
     * {@code POST  /replies} : Create a new reply.
     *
     * @param reply the reply to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new reply, or with status {@code 400 (Bad Request)} if the reply has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<Reply> createReply(@Valid @RequestBody Reply reply) throws URISyntaxException {
        log.debug("REST request to save Reply : {}", reply);
        if (reply.getId() != null) {
            throw new BadRequestAlertException("A new reply cannot already have an ID", ENTITY_NAME, "idexists");
        }
        Reply result = replyRepository.save(reply);
        return ResponseEntity
            .created(new URI("/api/replies/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    @PostMapping(value = "/new-reply-from-kobo", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<List<String>> saveReplyFromKobo(@Valid @RequestBody Map<String, Object> jsonRequest) throws URISyntaxException {

        ReplyFromKoboDTO replyFromKoboDTO = replyService.saveNewReplyFromKobo(jsonRequest);

        List<String> fieldListStr = new ArrayList<>();

        fieldListStr.add("ID FORM: " + replyFromKoboDTO.getSurveyId());
        fieldListStr.add("VERSION FORM: " + replyFromKoboDTO.getSurveyVersion());

        for (KoboAttachmentDTO attachmentDTO : replyFromKoboDTO.getAttachments()) {
            fieldListStr.add("NAME: " + attachmentDTO.getName() + "  |  URL: " + attachmentDTO.getUrlDownload());
        }

        if (replyFromKoboDTO.getCalculatedFields() != null) {
            for (Map<String, String> calculatedMap : replyFromKoboDTO.getCalculatedFields()) {
                for (Map.Entry<String, String> entry : calculatedMap.entrySet()) {
                    fieldListStr.add("KEY: " + entry.getKey() + "  |  VALUE: " + entry.getValue());
                }
            }
        }        

        if (replyFromKoboDTO.getReplies() != null) {
            for (Map<String, String> repliesMap : replyFromKoboDTO.getReplies()) {
                for (Map.Entry<String, String> entry : repliesMap.entrySet()) {
                    fieldListStr.add("KEY: " + entry.getKey() + "  |  VALUE: " + entry.getValue());
                }
            }
        }        

        ResponseEntity<List<String>> response = ResponseEntity.ok(fieldListStr);
        return response;
    }

    /**
     * {@code PUT  /replies/:id} : Updates an existing reply.
     *
     * @param id the id of the reply to save.
     * @param reply the reply to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated reply,
     * or with status {@code 400 (Bad Request)} if the reply is not valid,
     * or with status {@code 500 (Internal Server Error)} if the reply couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<Reply> updateReply(@PathVariable(value = "id", required = false) final Long id, @Valid @RequestBody Reply reply)
        throws URISyntaxException {
        log.debug("REST request to update Reply : {}, {}", id, reply);
        if (reply.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, reply.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Reply result = replyRepository.save(reply);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, reply.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /replies/:id} : Partial updates given fields of an existing reply, field will ignore if it is null
     *
     * @param id the id of the reply to save.
     * @param reply the reply to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated reply,
     * or with status {@code 400 (Bad Request)} if the reply is not valid,
     * or with status {@code 404 (Not Found)} if the reply is not found,
     * or with status {@code 500 (Internal Server Error)} if the reply couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<Reply> partialUpdateReply(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody Reply reply
    ) throws URISyntaxException {
        log.debug("REST request to partial update Reply partially : {}, {}", id, reply);
        if (reply.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, reply.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<Reply> result = replyRepository
            .findById(reply.getId())
            .map(existingReply -> {
                if (reply.getDate() != null) {
                    existingReply.setDate(reply.getDate());
                }
                if (reply.getReviewDate() != null) {
                    existingReply.setReviewDate(reply.getReviewDate());
                }
                if (reply.getReviewComment() != null) {
                    existingReply.setReviewComment(reply.getReviewComment());
                }

                return existingReply;
            })
            .map(replyRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, reply.getId().toString())
        );
    }

    /**
     * {@code GET  /replies} : get all the replies.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of replies in body.
     */
    @GetMapping("")
    public List<Reply> getAllReplies() {
        log.debug("REST request to get all Replies");
        return replyRepository.findAll();
    }

    /**
     * {@code GET  /replies/:id} : get the "id" reply.
     *
     * @param id the id of the reply to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the reply, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<Reply> getReply(@PathVariable("id") Long id) {
        log.debug("REST request to get Reply : {}", id);
        Optional<Reply> reply = replyRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(reply);
    }

    /**
     * {@code DELETE  /replies/:id} : delete the "id" reply.
     *
     * @param id the id of the reply to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteReply(@PathVariable("id") Long id) {
        log.debug("REST request to delete Reply : {}", id);
        replyRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
