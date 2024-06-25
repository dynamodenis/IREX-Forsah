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
import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.repository.ReplyDetailsRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link ReplyDetailsResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class ReplyDetailsResourceIT {

    private static final String DEFAULT_REPLY_TXT = "AAAAAAAAAA";
    private static final String UPDATED_REPLY_TXT = "BBBBBBBBBB";

    private static final String DEFAULT_QUESTION_X_PATH = "AAAAAAAAAA";
    private static final String UPDATED_QUESTION_X_PATH = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/reply-details";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ReplyDetailsRepository replyDetailsRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restReplyDetailsMockMvc;

    private ReplyDetails replyDetails;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyDetails createEntity(EntityManager em) {
        ReplyDetails replyDetails = new ReplyDetails().replyTxt(DEFAULT_REPLY_TXT).questionXPath(DEFAULT_QUESTION_X_PATH);
        return replyDetails;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyDetails createUpdatedEntity(EntityManager em) {
        ReplyDetails replyDetails = new ReplyDetails().replyTxt(UPDATED_REPLY_TXT).questionXPath(UPDATED_QUESTION_X_PATH);
        return replyDetails;
    }

    @BeforeEach
    public void initTest() {
        replyDetails = createEntity(em);
    }

    @Test
    @Transactional
    void createReplyDetails() throws Exception {
        int databaseSizeBeforeCreate = replyDetailsRepository.findAll().size();
        // Create the ReplyDetails
        restReplyDetailsMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyDetails)))
            .andExpect(status().isCreated());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeCreate + 1);
        ReplyDetails testReplyDetails = replyDetailsList.get(replyDetailsList.size() - 1);
        assertThat(testReplyDetails.getReplyTxt()).isEqualTo(DEFAULT_REPLY_TXT);
        assertThat(testReplyDetails.getQuestionXPath()).isEqualTo(DEFAULT_QUESTION_X_PATH);
    }

    @Test
    @Transactional
    void createReplyDetailsWithExistingId() throws Exception {
        // Create the ReplyDetails with an existing ID
        replyDetails.setId(1L);

        int databaseSizeBeforeCreate = replyDetailsRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restReplyDetailsMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyDetails)))
            .andExpect(status().isBadRequest());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void getAllReplyDetails() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        // Get all the replyDetailsList
        restReplyDetailsMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(replyDetails.getId().intValue())))
            .andExpect(jsonPath("$.[*].replyTxt").value(hasItem(DEFAULT_REPLY_TXT)))
            .andExpect(jsonPath("$.[*].questionXPath").value(hasItem(DEFAULT_QUESTION_X_PATH)));
    }

    @Test
    @Transactional
    void getReplyDetails() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        // Get the replyDetails
        restReplyDetailsMockMvc
            .perform(get(ENTITY_API_URL_ID, replyDetails.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(replyDetails.getId().intValue()))
            .andExpect(jsonPath("$.replyTxt").value(DEFAULT_REPLY_TXT))
            .andExpect(jsonPath("$.questionXPath").value(DEFAULT_QUESTION_X_PATH));
    }

    @Test
    @Transactional
    void getNonExistingReplyDetails() throws Exception {
        // Get the replyDetails
        restReplyDetailsMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingReplyDetails() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();

        // Update the replyDetails
        ReplyDetails updatedReplyDetails = replyDetailsRepository.findById(replyDetails.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedReplyDetails are not directly saved in db
        em.detach(updatedReplyDetails);
        updatedReplyDetails.replyTxt(UPDATED_REPLY_TXT).questionXPath(UPDATED_QUESTION_X_PATH);

        restReplyDetailsMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedReplyDetails.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedReplyDetails))
            )
            .andExpect(status().isOk());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
        ReplyDetails testReplyDetails = replyDetailsList.get(replyDetailsList.size() - 1);
        assertThat(testReplyDetails.getReplyTxt()).isEqualTo(UPDATED_REPLY_TXT);
        assertThat(testReplyDetails.getQuestionXPath()).isEqualTo(UPDATED_QUESTION_X_PATH);
    }

    @Test
    @Transactional
    void putNonExistingReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(
                put(ENTITY_API_URL_ID, replyDetails.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyDetails))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyDetails))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyDetails)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateReplyDetailsWithPatch() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();

        // Update the replyDetails using partial update
        ReplyDetails partialUpdatedReplyDetails = new ReplyDetails();
        partialUpdatedReplyDetails.setId(replyDetails.getId());

        partialUpdatedReplyDetails.questionXPath(UPDATED_QUESTION_X_PATH);

        restReplyDetailsMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyDetails.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyDetails))
            )
            .andExpect(status().isOk());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
        ReplyDetails testReplyDetails = replyDetailsList.get(replyDetailsList.size() - 1);
        assertThat(testReplyDetails.getReplyTxt()).isEqualTo(DEFAULT_REPLY_TXT);
        assertThat(testReplyDetails.getQuestionXPath()).isEqualTo(UPDATED_QUESTION_X_PATH);
    }

    @Test
    @Transactional
    void fullUpdateReplyDetailsWithPatch() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();

        // Update the replyDetails using partial update
        ReplyDetails partialUpdatedReplyDetails = new ReplyDetails();
        partialUpdatedReplyDetails.setId(replyDetails.getId());

        partialUpdatedReplyDetails.replyTxt(UPDATED_REPLY_TXT).questionXPath(UPDATED_QUESTION_X_PATH);

        restReplyDetailsMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyDetails.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyDetails))
            )
            .andExpect(status().isOk());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
        ReplyDetails testReplyDetails = replyDetailsList.get(replyDetailsList.size() - 1);
        assertThat(testReplyDetails.getReplyTxt()).isEqualTo(UPDATED_REPLY_TXT);
        assertThat(testReplyDetails.getQuestionXPath()).isEqualTo(UPDATED_QUESTION_X_PATH);
    }

    @Test
    @Transactional
    void patchNonExistingReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, replyDetails.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyDetails))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyDetails))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamReplyDetails() throws Exception {
        int databaseSizeBeforeUpdate = replyDetailsRepository.findAll().size();
        replyDetails.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyDetailsMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(replyDetails))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyDetails in the database
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteReplyDetails() throws Exception {
        // Initialize the database
        replyDetailsRepository.saveAndFlush(replyDetails);

        int databaseSizeBeforeDelete = replyDetailsRepository.findAll().size();

        // Delete the replyDetails
        restReplyDetailsMockMvc
            .perform(delete(ENTITY_API_URL_ID, replyDetails.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<ReplyDetails> replyDetailsList = replyDetailsRepository.findAll();
        assertThat(replyDetailsList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
