package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.ReplyState;
import org.irex.forsah.repository.ReplyStateRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.ReplyState}.
 */
@RestController
@RequestMapping("/api/reply-states")
@Transactional
public class ReplyStateResource {

    private final Logger log = LoggerFactory.getLogger(ReplyStateResource.class);

    private static final String ENTITY_NAME = "replyState";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final ReplyStateRepository replyStateRepository;

    public ReplyStateResource(ReplyStateRepository replyStateRepository) {
        this.replyStateRepository = replyStateRepository;
    }

    /**
     * {@code POST  /reply-states} : Create a new replyState.
     *
     * @param replyState the replyState to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new replyState, or with status {@code 400 (Bad Request)} if the replyState has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<ReplyState> createReplyState(@Valid @RequestBody ReplyState replyState) throws URISyntaxException {
        log.debug("REST request to save ReplyState : {}", replyState);
        if (replyState.getId() != null) {
            throw new BadRequestAlertException("A new replyState cannot already have an ID", ENTITY_NAME, "idexists");
        }
        ReplyState result = replyStateRepository.save(replyState);
        return ResponseEntity
            .created(new URI("/api/reply-states/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /reply-states/:id} : Updates an existing replyState.
     *
     * @param id the id of the replyState to save.
     * @param replyState the replyState to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyState,
     * or with status {@code 400 (Bad Request)} if the replyState is not valid,
     * or with status {@code 500 (Internal Server Error)} if the replyState couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<ReplyState> updateReplyState(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody ReplyState replyState
    ) throws URISyntaxException {
        log.debug("REST request to update ReplyState : {}, {}", id, replyState);
        if (replyState.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, replyState.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyStateRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        ReplyState result = replyStateRepository.save(replyState);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyState.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /reply-states/:id} : Partial updates given fields of an existing replyState, field will ignore if it is null
     *
     * @param id the id of the replyState to save.
     * @param replyState the replyState to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated replyState,
     * or with status {@code 400 (Bad Request)} if the replyState is not valid,
     * or with status {@code 404 (Not Found)} if the replyState is not found,
     * or with status {@code 500 (Internal Server Error)} if the replyState couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<ReplyState> partialUpdateReplyState(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody ReplyState replyState
    ) throws URISyntaxException {
        log.debug("REST request to partial update ReplyState partially : {}, {}", id, replyState);
        if (replyState.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, replyState.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!replyStateRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<ReplyState> result = replyStateRepository
            .findById(replyState.getId())
            .map(existingReplyState -> {
                if (replyState.getName() != null) {
                    existingReplyState.setName(replyState.getName());
                }
                if (replyState.getActive() != null) {
                    existingReplyState.setActive(replyState.getActive());
                }

                return existingReplyState;
            })
            .map(replyStateRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, replyState.getId().toString())
        );
    }

    /**
     * {@code GET  /reply-states} : get all the replyStates.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of replyStates in body.
     */
    @GetMapping("")
    public List<ReplyState> getAllReplyStates() {
        log.debug("REST request to get all ReplyStates");
        return replyStateRepository.findAll();
    }

    /**
     * {@code GET  /reply-states/:id} : get the "id" replyState.
     *
     * @param id the id of the replyState to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the replyState, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<ReplyState> getReplyState(@PathVariable("id") Long id) {
        log.debug("REST request to get ReplyState : {}", id);
        Optional<ReplyState> replyState = replyStateRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(replyState);
    }

    /**
     * {@code DELETE  /reply-states/:id} : delete the "id" replyState.
     *
     * @param id the id of the replyState to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteReplyState(@PathVariable("id") Long id) {
        log.debug("REST request to delete ReplyState : {}", id);
        replyStateRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
