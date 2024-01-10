package org.irex.forsah.web.rest;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.List;
import java.util.Objects;
import java.util.Optional;
import org.irex.forsah.domain.QuestionPossibleValue;
import org.irex.forsah.repository.QuestionPossibleValueRepository;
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
 * REST controller for managing {@link org.irex.forsah.domain.QuestionPossibleValue}.
 */
@RestController
@RequestMapping("/api/question-possible-values")
@Transactional
public class QuestionPossibleValueResource {

    private final Logger log = LoggerFactory.getLogger(QuestionPossibleValueResource.class);

    private static final String ENTITY_NAME = "questionPossibleValue";

    @Value("${jhipster.clientApp.name}")
    private String applicationName;

    private final QuestionPossibleValueRepository questionPossibleValueRepository;

    public QuestionPossibleValueResource(QuestionPossibleValueRepository questionPossibleValueRepository) {
        this.questionPossibleValueRepository = questionPossibleValueRepository;
    }

    /**
     * {@code POST  /question-possible-values} : Create a new questionPossibleValue.
     *
     * @param questionPossibleValue the questionPossibleValue to create.
     * @return the {@link ResponseEntity} with status {@code 201 (Created)} and with body the new questionPossibleValue, or with status {@code 400 (Bad Request)} if the questionPossibleValue has already an ID.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PostMapping("")
    public ResponseEntity<QuestionPossibleValue> createQuestionPossibleValue(
        @Valid @RequestBody QuestionPossibleValue questionPossibleValue
    ) throws URISyntaxException {
        log.debug("REST request to save QuestionPossibleValue : {}", questionPossibleValue);
        if (questionPossibleValue.getId() != null) {
            throw new BadRequestAlertException("A new questionPossibleValue cannot already have an ID", ENTITY_NAME, "idexists");
        }
        QuestionPossibleValue result = questionPossibleValueRepository.save(questionPossibleValue);
        return ResponseEntity
            .created(new URI("/api/question-possible-values/" + result.getId()))
            .headers(HeaderUtil.createEntityCreationAlert(applicationName, true, ENTITY_NAME, result.getId().toString()))
            .body(result);
    }

    /**
     * {@code PUT  /question-possible-values/:id} : Updates an existing questionPossibleValue.
     *
     * @param id the id of the questionPossibleValue to save.
     * @param questionPossibleValue the questionPossibleValue to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated questionPossibleValue,
     * or with status {@code 400 (Bad Request)} if the questionPossibleValue is not valid,
     * or with status {@code 500 (Internal Server Error)} if the questionPossibleValue couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PutMapping("/{id}")
    public ResponseEntity<QuestionPossibleValue> updateQuestionPossibleValue(
        @PathVariable(value = "id", required = false) final Long id,
        @Valid @RequestBody QuestionPossibleValue questionPossibleValue
    ) throws URISyntaxException {
        log.debug("REST request to update QuestionPossibleValue : {}, {}", id, questionPossibleValue);
        if (questionPossibleValue.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, questionPossibleValue.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!questionPossibleValueRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        QuestionPossibleValue result = questionPossibleValueRepository.save(questionPossibleValue);
        return ResponseEntity
            .ok()
            .headers(HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, questionPossibleValue.getId().toString()))
            .body(result);
    }

    /**
     * {@code PATCH  /question-possible-values/:id} : Partial updates given fields of an existing questionPossibleValue, field will ignore if it is null
     *
     * @param id the id of the questionPossibleValue to save.
     * @param questionPossibleValue the questionPossibleValue to update.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the updated questionPossibleValue,
     * or with status {@code 400 (Bad Request)} if the questionPossibleValue is not valid,
     * or with status {@code 404 (Not Found)} if the questionPossibleValue is not found,
     * or with status {@code 500 (Internal Server Error)} if the questionPossibleValue couldn't be updated.
     * @throws URISyntaxException if the Location URI syntax is incorrect.
     */
    @PatchMapping(value = "/{id}", consumes = { "application/json", "application/merge-patch+json" })
    public ResponseEntity<QuestionPossibleValue> partialUpdateQuestionPossibleValue(
        @PathVariable(value = "id", required = false) final Long id,
        @NotNull @RequestBody QuestionPossibleValue questionPossibleValue
    ) throws URISyntaxException {
        log.debug("REST request to partial update QuestionPossibleValue partially : {}, {}", id, questionPossibleValue);
        if (questionPossibleValue.getId() == null) {
            throw new BadRequestAlertException("Invalid id", ENTITY_NAME, "idnull");
        }
        if (!Objects.equals(id, questionPossibleValue.getId())) {
            throw new BadRequestAlertException("Invalid ID", ENTITY_NAME, "idinvalid");
        }

        if (!questionPossibleValueRepository.existsById(id)) {
            throw new BadRequestAlertException("Entity not found", ENTITY_NAME, "idnotfound");
        }

        Optional<QuestionPossibleValue> result = questionPossibleValueRepository
            .findById(questionPossibleValue.getId())
            .map(existingQuestionPossibleValue -> {
                if (questionPossibleValue.getValue() != null) {
                    existingQuestionPossibleValue.setValue(questionPossibleValue.getValue());
                }
                if (questionPossibleValue.getOrder() != null) {
                    existingQuestionPossibleValue.setOrder(questionPossibleValue.getOrder());
                }

                return existingQuestionPossibleValue;
            })
            .map(questionPossibleValueRepository::save);

        return ResponseUtil.wrapOrNotFound(
            result,
            HeaderUtil.createEntityUpdateAlert(applicationName, true, ENTITY_NAME, questionPossibleValue.getId().toString())
        );
    }

    /**
     * {@code GET  /question-possible-values} : get all the questionPossibleValues.
     *
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and the list of questionPossibleValues in body.
     */
    @GetMapping("")
    public List<QuestionPossibleValue> getAllQuestionPossibleValues() {
        log.debug("REST request to get all QuestionPossibleValues");
        return questionPossibleValueRepository.findAll();
    }

    /**
     * {@code GET  /question-possible-values/:id} : get the "id" questionPossibleValue.
     *
     * @param id the id of the questionPossibleValue to retrieve.
     * @return the {@link ResponseEntity} with status {@code 200 (OK)} and with body the questionPossibleValue, or with status {@code 404 (Not Found)}.
     */
    @GetMapping("/{id}")
    public ResponseEntity<QuestionPossibleValue> getQuestionPossibleValue(@PathVariable("id") Long id) {
        log.debug("REST request to get QuestionPossibleValue : {}", id);
        Optional<QuestionPossibleValue> questionPossibleValue = questionPossibleValueRepository.findById(id);
        return ResponseUtil.wrapOrNotFound(questionPossibleValue);
    }

    /**
     * {@code DELETE  /question-possible-values/:id} : delete the "id" questionPossibleValue.
     *
     * @param id the id of the questionPossibleValue to delete.
     * @return the {@link ResponseEntity} with status {@code 204 (NO_CONTENT)}.
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteQuestionPossibleValue(@PathVariable("id") Long id) {
        log.debug("REST request to delete QuestionPossibleValue : {}", id);
        questionPossibleValueRepository.deleteById(id);
        return ResponseEntity
            .noContent()
            .headers(HeaderUtil.createEntityDeletionAlert(applicationName, true, ENTITY_NAME, id.toString()))
            .build();
    }
}
