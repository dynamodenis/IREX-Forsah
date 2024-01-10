package org.irex.forsah.web.rest;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import jakarta.persistence.EntityManager;
import java.util.List;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;
import org.irex.forsah.IntegrationTest;
import org.irex.forsah.domain.QuestionPossibleValue;
import org.irex.forsah.repository.QuestionPossibleValueRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link QuestionPossibleValueResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class QuestionPossibleValueResourceIT {

    private static final String DEFAULT_VALUE = "AAAAAAAAAA";
    private static final String UPDATED_VALUE = "BBBBBBBBBB";

    private static final Integer DEFAULT_ORDER = 1;
    private static final Integer UPDATED_ORDER = 2;

    private static final String ENTITY_API_URL = "/api/question-possible-values";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private QuestionPossibleValueRepository questionPossibleValueRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restQuestionPossibleValueMockMvc;

    private QuestionPossibleValue questionPossibleValue;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static QuestionPossibleValue createEntity(EntityManager em) {
        QuestionPossibleValue questionPossibleValue = new QuestionPossibleValue().value(DEFAULT_VALUE).order(DEFAULT_ORDER);
        return questionPossibleValue;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static QuestionPossibleValue createUpdatedEntity(EntityManager em) {
        QuestionPossibleValue questionPossibleValue = new QuestionPossibleValue().value(UPDATED_VALUE).order(UPDATED_ORDER);
        return questionPossibleValue;
    }

    @BeforeEach
    public void initTest() {
        questionPossibleValue = createEntity(em);
    }

    @Test
    @Transactional
    void createQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeCreate = questionPossibleValueRepository.findAll().size();
        // Create the QuestionPossibleValue
        restQuestionPossibleValueMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isCreated());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeCreate + 1);
        QuestionPossibleValue testQuestionPossibleValue = questionPossibleValueList.get(questionPossibleValueList.size() - 1);
        assertThat(testQuestionPossibleValue.getValue()).isEqualTo(DEFAULT_VALUE);
        assertThat(testQuestionPossibleValue.getOrder()).isEqualTo(DEFAULT_ORDER);
    }

    @Test
    @Transactional
    void createQuestionPossibleValueWithExistingId() throws Exception {
        // Create the QuestionPossibleValue with an existing ID
        questionPossibleValue.setId(1L);

        int databaseSizeBeforeCreate = questionPossibleValueRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restQuestionPossibleValueMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkValueIsRequired() throws Exception {
        int databaseSizeBeforeTest = questionPossibleValueRepository.findAll().size();
        // set the field null
        questionPossibleValue.setValue(null);

        // Create the QuestionPossibleValue, which fails.

        restQuestionPossibleValueMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllQuestionPossibleValues() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        // Get all the questionPossibleValueList
        restQuestionPossibleValueMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(questionPossibleValue.getId().intValue())))
            .andExpect(jsonPath("$.[*].value").value(hasItem(DEFAULT_VALUE)))
            .andExpect(jsonPath("$.[*].order").value(hasItem(DEFAULT_ORDER)));
    }

    @Test
    @Transactional
    void getQuestionPossibleValue() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        // Get the questionPossibleValue
        restQuestionPossibleValueMockMvc
            .perform(get(ENTITY_API_URL_ID, questionPossibleValue.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(questionPossibleValue.getId().intValue()))
            .andExpect(jsonPath("$.value").value(DEFAULT_VALUE))
            .andExpect(jsonPath("$.order").value(DEFAULT_ORDER));
    }

    @Test
    @Transactional
    void getNonExistingQuestionPossibleValue() throws Exception {
        // Get the questionPossibleValue
        restQuestionPossibleValueMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingQuestionPossibleValue() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();

        // Update the questionPossibleValue
        QuestionPossibleValue updatedQuestionPossibleValue = questionPossibleValueRepository
            .findById(questionPossibleValue.getId())
            .orElseThrow();
        // Disconnect from session so that the updates on updatedQuestionPossibleValue are not directly saved in db
        em.detach(updatedQuestionPossibleValue);
        updatedQuestionPossibleValue.value(UPDATED_VALUE).order(UPDATED_ORDER);

        restQuestionPossibleValueMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedQuestionPossibleValue.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedQuestionPossibleValue))
            )
            .andExpect(status().isOk());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
        QuestionPossibleValue testQuestionPossibleValue = questionPossibleValueList.get(questionPossibleValueList.size() - 1);
        assertThat(testQuestionPossibleValue.getValue()).isEqualTo(UPDATED_VALUE);
        assertThat(testQuestionPossibleValue.getOrder()).isEqualTo(UPDATED_ORDER);
    }

    @Test
    @Transactional
    void putNonExistingQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                put(ENTITY_API_URL_ID, questionPossibleValue.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                put(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateQuestionPossibleValueWithPatch() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();

        // Update the questionPossibleValue using partial update
        QuestionPossibleValue partialUpdatedQuestionPossibleValue = new QuestionPossibleValue();
        partialUpdatedQuestionPossibleValue.setId(questionPossibleValue.getId());

        partialUpdatedQuestionPossibleValue.value(UPDATED_VALUE);

        restQuestionPossibleValueMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedQuestionPossibleValue.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedQuestionPossibleValue))
            )
            .andExpect(status().isOk());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
        QuestionPossibleValue testQuestionPossibleValue = questionPossibleValueList.get(questionPossibleValueList.size() - 1);
        assertThat(testQuestionPossibleValue.getValue()).isEqualTo(UPDATED_VALUE);
        assertThat(testQuestionPossibleValue.getOrder()).isEqualTo(DEFAULT_ORDER);
    }

    @Test
    @Transactional
    void fullUpdateQuestionPossibleValueWithPatch() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();

        // Update the questionPossibleValue using partial update
        QuestionPossibleValue partialUpdatedQuestionPossibleValue = new QuestionPossibleValue();
        partialUpdatedQuestionPossibleValue.setId(questionPossibleValue.getId());

        partialUpdatedQuestionPossibleValue.value(UPDATED_VALUE).order(UPDATED_ORDER);

        restQuestionPossibleValueMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedQuestionPossibleValue.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedQuestionPossibleValue))
            )
            .andExpect(status().isOk());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
        QuestionPossibleValue testQuestionPossibleValue = questionPossibleValueList.get(questionPossibleValueList.size() - 1);
        assertThat(testQuestionPossibleValue.getValue()).isEqualTo(UPDATED_VALUE);
        assertThat(testQuestionPossibleValue.getOrder()).isEqualTo(UPDATED_ORDER);
    }

    @Test
    @Transactional
    void patchNonExistingQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, questionPossibleValue.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamQuestionPossibleValue() throws Exception {
        int databaseSizeBeforeUpdate = questionPossibleValueRepository.findAll().size();
        questionPossibleValue.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionPossibleValueMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionPossibleValue))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the QuestionPossibleValue in the database
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteQuestionPossibleValue() throws Exception {
        // Initialize the database
        questionPossibleValueRepository.saveAndFlush(questionPossibleValue);

        int databaseSizeBeforeDelete = questionPossibleValueRepository.findAll().size();

        // Delete the questionPossibleValue
        restQuestionPossibleValueMockMvc
            .perform(delete(ENTITY_API_URL_ID, questionPossibleValue.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<QuestionPossibleValue> questionPossibleValueList = questionPossibleValueRepository.findAll();
        assertThat(questionPossibleValueList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
