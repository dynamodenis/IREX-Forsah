package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.QuestionReplyType;
import org.irex.forsah.repository.QuestionReplyTypeRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.QuestionReplyType}.
 */
@RestController
@RequestMapping("/api/question-reply-types")
@Transactional
public class QuestionReplyTypeResource {

    private final Logger log = LoggerFactory.getLogger(QuestionReplyTypeResource.class);

    private static final String ENTITY_NAME = "questionReplyType";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final QuestionReplyTypeRepository questionReplyTypeRepository;

    public QuestionReplyTypeResource(QuestionReplyTypeRepository questionReplyTypeRepository) {
        this.questionReplyTypeRepository = questionReplyTypeRepository;
    }

    /**
     * {@code POST  /question-reply-types} : Create a new questionReplyType.
     *
     * @param questionReplyType the questionReplyType to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new questionReplyType, or with status {@code 400 (Bad Request)} if the questionReplyType has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<QuestionReplyType> createQuestionReplyType(@Valid @RequestBody QuestionReplyType questionReplyType)
        throws URISyntaxException {
        log.debug("REST request to save QuestionReplyType : {}", questionReplyType);
        if (questionReplyType.getId() != null) {
            throw new BadRequestAlertException("A new questionReplyType cannot already have an ID", ENTITY_NAME, "idexists");
        }
        QuestionReplyType result = questionReplyTypeRepository.save(questionReplyType);
        return ResponseEntity
            .created(new URI("/api/question-reply-types/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /question-reply-types/:id} : Updates an existing questionReplyType.
     *
     * @param id the id of the questionReplyType to save.
     * @param questionReplyType the questionReplyType to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated questionReplyType,
     * or with status {@code 400 (Bad Request)} if the questionReplyType is not valid,
     * or with status {@code 500 (Internal Server Error)} if the questionReplyType couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<QuestionReplyType> updateQuestionReplyType(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody QuestionReplyType questionReplyType
    ) throws URISyntaxException {
        log.debug("REST request to update QuestionReplyType : {}, {}", id, questionReplyType);
        if (questionReplyType.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, questionReplyType.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!questionReplyTypeRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        QuestionReplyType result = questionReplyTypeRepository.save(questionReplyType);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, questionReplyType.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /question-reply-types/:id} : Partial updates given fields of an existing questionReplyType, field will ignore if it is null
     *
     * @param id the id of the questionReplyType to save.
     * @param questionReplyType the questionReplyType to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated questionReplyType,
     * or with status {@code 400 (Bad Request)} if the questionReplyType is not valid,
     * or with status {@code 404 (Not Found)} if the questionReplyType is not found,
     * or with status {@code 500 (Internal Server Error)} if the questionReplyType couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<QuestionReplyType> partialUpdateQuestionReplyType(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody QuestionReplyType questionReplyType
    ) throws URISyntaxException {
        log.debug("REST request to partial update QuestionReplyType partially : {}, {}", id, questionReplyType);
        if (questionReplyType.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, questionReplyType.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!questionReplyTypeRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<QuestionReplyType> result = questionReplyTypeRepository
            .findById(questionReplyType.getId())
            .map(existingQuestionReplyType -> {
                if (questionReplyType.getName() != null) {
                    existingQuestionReplyType.setName(questionReplyType.getName());
                }
                if (questionReplyType.getDescription() != null) {
                    existingQuestionReplyType.setDescription(questionReplyType.getDescription());
                }

                return existingQuestionReplyType;
            })
            .map(questionReplyTypeRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, questionReplyType.getId().toString())
        );
    }

    /**
     * {@code GET  /question-reply-types} : get all the questionReplyTypes.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of questionReplyTypes in body.
     */
    @GetMapping("")
    public List<QuestionReplyType> getAllQuestionReplyTypes() {
        log.debug("REST request to get all QuestionReplyTypes");
        return questionReplyTypeRepository.findAll();
    }

    /**
     * {@code GET  /question-reply-types/:id} : get the "id" questionReplyType.
     *
     * @param id the id of the questionReplyType to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the questionReplyType, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<QuestionReplyType> getQuestionReplyType(@PathVariable("id") Long id) {
        log.debug("REST request to get QuestionReplyType : {}", id);
        Optional<QuestionReplyType> questionReplyType = questionReplyTypeRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(questionReplyType);
    }

    /**
     * {@code DELETE  /question-reply-types/:id} : delete the "id" questionReplyType.
     *
     * @param id the id of the questionReplyType to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteQuestionReplyType(@PathVariable("id") Long id) {
        log.debug("REST request to delete QuestionReplyType : {}", id);
        questionReplyTypeRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
