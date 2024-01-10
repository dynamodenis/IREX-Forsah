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
import org.irex.forsah.domain.QuestionReplyType;
import org.irex.forsah.repository.QuestionReplyTypeRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link QuestionReplyTypeResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class QuestionReplyTypeResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_DESCRIPTION = "AAAAAAAAAA";
    private static final String UPDATED_DESCRIPTION = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/question-reply-types";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private QuestionReplyTypeRepository questionReplyTypeRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restQuestionReplyTypeMockMvc;

    private QuestionReplyType questionReplyType;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static QuestionReplyType createEntity(EntityManager em) {
        QuestionReplyType questionReplyType = new QuestionReplyType().name(DEFAULT_NAME).description(DEFAULT_DESCRIPTION);
        return questionReplyType;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static QuestionReplyType createUpdatedEntity(EntityManager em) {
        QuestionReplyType questionReplyType = new QuestionReplyType().name(UPDATED_NAME).description(UPDATED_DESCRIPTION);
        return questionReplyType;
    }

    @BeforeEach
    public void initTest() {
        questionReplyType = createEntity(em);
    }

    @Test
    @Transactional
    void createQuestionReplyType() throws Exception {
        int databaseSizeBeforeCreate = questionReplyTypeRepository.findAll().size();
        // Create the QuestionReplyType
        restQuestionReplyTypeMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isCreated());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeCreate + 1);
        QuestionReplyType testQuestionReplyType = questionReplyTypeList.get(questionReplyTypeList.size() - 1);
        assertThat(testQuestionReplyType.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testQuestionReplyType.getDescription()).isEqualTo(DEFAULT_DESCRIPTION);
    }

    @Test
    @Transactional
    void createQuestionReplyTypeWithExistingId() throws Exception {
        // Create the QuestionReplyType with an existing ID
        questionReplyType.setId(1L);

        int databaseSizeBeforeCreate = questionReplyTypeRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restQuestionReplyTypeMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = questionReplyTypeRepository.findAll().size();
        // set the field null
        questionReplyType.setName(null);

        // Create the QuestionReplyType, which fails.

        restQuestionReplyTypeMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllQuestionReplyTypes() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        // Get all the questionReplyTypeList
        restQuestionReplyTypeMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(questionReplyType.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].description").value(hasItem(DEFAULT_DESCRIPTION)));
    }

    @Test
    @Transactional
    void getQuestionReplyType() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        // Get the questionReplyType
        restQuestionReplyTypeMockMvc
            .perform(get(ENTITY_API_URL_ID, questionReplyType.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(questionReplyType.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME))
            .andExpect(jsonPath("$.description").value(DEFAULT_DESCRIPTION));
    }

    @Test
    @Transactional
    void getNonExistingQuestionReplyType() throws Exception {
        // Get the questionReplyType
        restQuestionReplyTypeMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingQuestionReplyType() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();

        // Update the questionReplyType
        QuestionReplyType updatedQuestionReplyType = questionReplyTypeRepository.findById(questionReplyType.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedQuestionReplyType are not directly saved in db
        em.detach(updatedQuestionReplyType);
        updatedQuestionReplyType.name(UPDATED_NAME).description(UPDATED_DESCRIPTION);

        restQuestionReplyTypeMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedQuestionReplyType.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedQuestionReplyType))
            )
            .andExpect(status().isOk());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
        QuestionReplyType testQuestionReplyType = questionReplyTypeList.get(questionReplyTypeList.size() - 1);
        assertThat(testQuestionReplyType.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testQuestionReplyType.getDescription()).isEqualTo(UPDATED_DESCRIPTION);
    }

    @Test
    @Transactional
    void putNonExistingQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                put(ENTITY_API_URL_ID, questionReplyType.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateQuestionReplyTypeWithPatch() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();

        // Update the questionReplyType using partial update
        QuestionReplyType partialUpdatedQuestionReplyType = new QuestionReplyType();
        partialUpdatedQuestionReplyType.setId(questionReplyType.getId());

        partialUpdatedQuestionReplyType.description(UPDATED_DESCRIPTION);

        restQuestionReplyTypeMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedQuestionReplyType.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedQuestionReplyType))
            )
            .andExpect(status().isOk());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
        QuestionReplyType testQuestionReplyType = questionReplyTypeList.get(questionReplyTypeList.size() - 1);
        assertThat(testQuestionReplyType.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testQuestionReplyType.getDescription()).isEqualTo(UPDATED_DESCRIPTION);
    }

    @Test
    @Transactional
    void fullUpdateQuestionReplyTypeWithPatch() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();

        // Update the questionReplyType using partial update
        QuestionReplyType partialUpdatedQuestionReplyType = new QuestionReplyType();
        partialUpdatedQuestionReplyType.setId(questionReplyType.getId());

        partialUpdatedQuestionReplyType.name(UPDATED_NAME).description(UPDATED_DESCRIPTION);

        restQuestionReplyTypeMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedQuestionReplyType.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedQuestionReplyType))
            )
            .andExpect(status().isOk());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
        QuestionReplyType testQuestionReplyType = questionReplyTypeList.get(questionReplyTypeList.size() - 1);
        assertThat(testQuestionReplyType.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testQuestionReplyType.getDescription()).isEqualTo(UPDATED_DESCRIPTION);
    }

    @Test
    @Transactional
    void patchNonExistingQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, questionReplyType.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isBadRequest());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamQuestionReplyType() throws Exception {
        int databaseSizeBeforeUpdate = questionReplyTypeRepository.findAll().size();
        questionReplyType.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restQuestionReplyTypeMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(questionReplyType))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the QuestionReplyType in the database
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteQuestionReplyType() throws Exception {
        // Initialize the database
        questionReplyTypeRepository.saveAndFlush(questionReplyType);

        int databaseSizeBeforeDelete = questionReplyTypeRepository.findAll().size();

        // Delete the questionReplyType
        restQuestionReplyTypeMockMvc
            .perform(delete(ENTITY_API_URL_ID, questionReplyType.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<QuestionReplyType> questionReplyTypeList = questionReplyTypeRepository.findAll();
        assertThat(questionReplyTypeList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
