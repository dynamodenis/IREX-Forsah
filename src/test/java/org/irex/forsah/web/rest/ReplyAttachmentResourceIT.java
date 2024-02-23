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
import org.irex.forsah.domain.ReplyAttachment;
import org.irex.forsah.repository.ReplyAttachmentRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link ReplyAttachmentResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class ReplyAttachmentResourceIT {

    private static final String DEFAULT_FILE_NAME = "AAAAAAAAAA";
    private static final String UPDATED_FILE_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_URL = "AAAAAAAAAA";
    private static final String UPDATED_URL = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/reply-attachments";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ReplyAttachmentRepository replyAttachmentRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restReplyAttachmentMockMvc;

    private ReplyAttachment replyAttachment;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyAttachment createEntity(EntityManager em) {
        ReplyAttachment replyAttachment = new ReplyAttachment().fileName(DEFAULT_FILE_NAME).url(DEFAULT_URL);
        return replyAttachment;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyAttachment createUpdatedEntity(EntityManager em) {
        ReplyAttachment replyAttachment = new ReplyAttachment().fileName(UPDATED_FILE_NAME).url(UPDATED_URL);
        return replyAttachment;
    }

    @BeforeEach
    public void initTest() {
        replyAttachment = createEntity(em);
    }

    @Test
    @Transactional
    void createReplyAttachment() throws Exception {
        int databaseSizeBeforeCreate = replyAttachmentRepository.findAll().size();
        // Create the ReplyAttachment
        restReplyAttachmentMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isCreated());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeCreate + 1);
        ReplyAttachment testReplyAttachment = replyAttachmentList.get(replyAttachmentList.size() - 1);
        assertThat(testReplyAttachment.getFileName()).isEqualTo(DEFAULT_FILE_NAME);
        assertThat(testReplyAttachment.getUrl()).isEqualTo(DEFAULT_URL);
    }

    @Test
    @Transactional
    void createReplyAttachmentWithExistingId() throws Exception {
        // Create the ReplyAttachment with an existing ID
        replyAttachment.setId(1L);

        int databaseSizeBeforeCreate = replyAttachmentRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restReplyAttachmentMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void getAllReplyAttachments() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        // Get all the replyAttachmentList
        restReplyAttachmentMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(replyAttachment.getId().intValue())))
            .andExpect(jsonPath("$.[*].fileName").value(hasItem(DEFAULT_FILE_NAME)))
            .andExpect(jsonPath("$.[*].url").value(hasItem(DEFAULT_URL)));
    }

    @Test
    @Transactional
    void getReplyAttachment() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        // Get the replyAttachment
        restReplyAttachmentMockMvc
            .perform(get(ENTITY_API_URL_ID, replyAttachment.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(replyAttachment.getId().intValue()))
            .andExpect(jsonPath("$.fileName").value(DEFAULT_FILE_NAME))
            .andExpect(jsonPath("$.url").value(DEFAULT_URL));
    }

    @Test
    @Transactional
    void getNonExistingReplyAttachment() throws Exception {
        // Get the replyAttachment
        restReplyAttachmentMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingReplyAttachment() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();

        // Update the replyAttachment
        ReplyAttachment updatedReplyAttachment = replyAttachmentRepository.findById(replyAttachment.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedReplyAttachment are not directly saved in db
        em.detach(updatedReplyAttachment);
        updatedReplyAttachment.fileName(UPDATED_FILE_NAME).url(UPDATED_URL);

        restReplyAttachmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedReplyAttachment.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedReplyAttachment))
            )
            .andExpect(status().isOk());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
        ReplyAttachment testReplyAttachment = replyAttachmentList.get(replyAttachmentList.size() - 1);
        assertThat(testReplyAttachment.getFileName()).isEqualTo(UPDATED_FILE_NAME);
        assertThat(testReplyAttachment.getUrl()).isEqualTo(UPDATED_URL);
    }

    @Test
    @Transactional
    void putNonExistingReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, replyAttachment.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateReplyAttachmentWithPatch() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();

        // Update the replyAttachment using partial update
        ReplyAttachment partialUpdatedReplyAttachment = new ReplyAttachment();
        partialUpdatedReplyAttachment.setId(replyAttachment.getId());

        partialUpdatedReplyAttachment.fileName(UPDATED_FILE_NAME);

        restReplyAttachmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyAttachment.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyAttachment))
            )
            .andExpect(status().isOk());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
        ReplyAttachment testReplyAttachment = replyAttachmentList.get(replyAttachmentList.size() - 1);
        assertThat(testReplyAttachment.getFileName()).isEqualTo(UPDATED_FILE_NAME);
        assertThat(testReplyAttachment.getUrl()).isEqualTo(DEFAULT_URL);
    }

    @Test
    @Transactional
    void fullUpdateReplyAttachmentWithPatch() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();

        // Update the replyAttachment using partial update
        ReplyAttachment partialUpdatedReplyAttachment = new ReplyAttachment();
        partialUpdatedReplyAttachment.setId(replyAttachment.getId());

        partialUpdatedReplyAttachment.fileName(UPDATED_FILE_NAME).url(UPDATED_URL);

        restReplyAttachmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyAttachment.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyAttachment))
            )
            .andExpect(status().isOk());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
        ReplyAttachment testReplyAttachment = replyAttachmentList.get(replyAttachmentList.size() - 1);
        assertThat(testReplyAttachment.getFileName()).isEqualTo(UPDATED_FILE_NAME);
        assertThat(testReplyAttachment.getUrl()).isEqualTo(UPDATED_URL);
    }

    @Test
    @Transactional
    void patchNonExistingReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, replyAttachment.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamReplyAttachment() throws Exception {
        int databaseSizeBeforeUpdate = replyAttachmentRepository.findAll().size();
        replyAttachment.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyAttachmentMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyAttachment))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyAttachment in the database
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteReplyAttachment() throws Exception {
        // Initialize the database
        replyAttachmentRepository.saveAndFlush(replyAttachment);

        int databaseSizeBeforeDelete = replyAttachmentRepository.findAll().size();

        // Delete the replyAttachment
        restReplyAttachmentMockMvc
            .perform(delete(ENTITY_API_URL_ID, replyAttachment.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<ReplyAttachment> replyAttachmentList = replyAttachmentRepository.findAll();
        assertThat(replyAttachmentList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
