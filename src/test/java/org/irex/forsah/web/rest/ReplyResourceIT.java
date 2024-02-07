package org.irex.forsah.web.rest;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import jakarta.persistence.EntityManager;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.List;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;
import org.irex.forsah.IntegrationTest;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.repository.ReplyRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link ReplyResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class ReplyResourceIT {

    private static final LocalDate DEFAULT_DATE = LocalDate.ofEpochDay(0L);
    private static final LocalDate UPDATED_DATE = LocalDate.now(ZoneId.systemDefault());

    private static final LocalDate DEFAULT_REVIEW_DATE = LocalDate.ofEpochDay(0L);
    private static final LocalDate UPDATED_REVIEW_DATE = LocalDate.now(ZoneId.systemDefault());

    private static final String DEFAULT_REVIEW_COMMENT = "AAAAAAAAAA";
    private static final String UPDATED_REVIEW_COMMENT = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/replies";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ReplyRepository replyRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restReplyMockMvc;

    private Reply reply;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Reply createEntity(EntityManager em) {
        Reply reply = new Reply().date(DEFAULT_DATE).reviewDate(DEFAULT_REVIEW_DATE).reviewComment(DEFAULT_REVIEW_COMMENT);
        // Add required entity
        Survey survey;
        if (TestUtil.findAll(em, Survey.class).isEmpty()) {
            survey = SurveyResourceIT.createEntity(em);
            em.persist(survey);
            em.flush();
        } else {
            survey = TestUtil.findAll(em, Survey.class).get(0);
        }
        reply.setSurvey(survey);
        return reply;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Reply createUpdatedEntity(EntityManager em) {
        Reply reply = new Reply().date(UPDATED_DATE).reviewDate(UPDATED_REVIEW_DATE).reviewComment(UPDATED_REVIEW_COMMENT);
        // Add required entity
        Survey survey;
        if (TestUtil.findAll(em, Survey.class).isEmpty()) {
            survey = SurveyResourceIT.createUpdatedEntity(em);
            em.persist(survey);
            em.flush();
        } else {
            survey = TestUtil.findAll(em, Survey.class).get(0);
        }
        reply.setSurvey(survey);
        return reply;
    }

    @BeforeEach
    public void initTest() {
        reply = createEntity(em);
    }

    @Test
    @Transactional
    void createReply() throws Exception {
        int databaseSizeBeforeCreate = replyRepository.findAll().size();
        // Create the Reply
        restReplyMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(reply)))
            .andExpect(status().isCreated());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeCreate + 1);
        Reply testReply = replyList.get(replyList.size() - 1);
        assertThat(testReply.getDate()).isEqualTo(DEFAULT_DATE);
        assertThat(testReply.getReviewDate()).isEqualTo(DEFAULT_REVIEW_DATE);
        assertThat(testReply.getReviewComment()).isEqualTo(DEFAULT_REVIEW_COMMENT);
    }

    @Test
    @Transactional
    void createReplyWithExistingId() throws Exception {
        // Create the Reply with an existing ID
        reply.setId(1L);

        int databaseSizeBeforeCreate = replyRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restReplyMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(reply)))
            .andExpect(status().isBadRequest());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkDateIsRequired() throws Exception {
        int databaseSizeBeforeTest = replyRepository.findAll().size();
        // set the field null
        reply.setDate(null);

        // Create the Reply, which fails.

        restReplyMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(reply)))
            .andExpect(status().isBadRequest());

        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllReplies() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        // Get all the replyList
        restReplyMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(reply.getId().intValue())))
            .andExpect(jsonPath("$.[*].date").value(hasItem(DEFAULT_DATE.toString())))
            .andExpect(jsonPath("$.[*].reviewDate").value(hasItem(DEFAULT_REVIEW_DATE.toString())))
            .andExpect(jsonPath("$.[*].reviewComment").value(hasItem(DEFAULT_REVIEW_COMMENT)));
    }

    @Test
    @Transactional
    void getReply() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        // Get the reply
        restReplyMockMvc
            .perform(get(ENTITY_API_URL_ID, reply.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(reply.getId().intValue()))
            .andExpect(jsonPath("$.date").value(DEFAULT_DATE.toString()))
            .andExpect(jsonPath("$.reviewDate").value(DEFAULT_REVIEW_DATE.toString()))
            .andExpect(jsonPath("$.reviewComment").value(DEFAULT_REVIEW_COMMENT));
    }

    @Test
    @Transactional
    void getNonExistingReply() throws Exception {
        // Get the reply
        restReplyMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingReply() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        int databaseSizeBeforeUpdate = replyRepository.findAll().size();

        // Update the reply
        Reply updatedReply = replyRepository.findById(reply.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedReply are not directly saved in db
        em.detach(updatedReply);
        updatedReply.date(UPDATED_DATE).reviewDate(UPDATED_REVIEW_DATE).reviewComment(UPDATED_REVIEW_COMMENT);

        restReplyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedReply.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedReply))
            )
            .andExpect(status().isOk());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
        Reply testReply = replyList.get(replyList.size() - 1);
        assertThat(testReply.getDate()).isEqualTo(UPDATED_DATE);
        assertThat(testReply.getReviewDate()).isEqualTo(UPDATED_REVIEW_DATE);
        assertThat(testReply.getReviewComment()).isEqualTo(UPDATED_REVIEW_COMMENT);
    }

    @Test
    @Transactional
    void putNonExistingReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, reply.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(reply))
            )
            .andExpect(status().isBadRequest());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(reply))
            )
            .andExpect(status().isBadRequest());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(reply)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateReplyWithPatch() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        int databaseSizeBeforeUpdate = replyRepository.findAll().size();

        // Update the reply using partial update
        Reply partialUpdatedReply = new Reply();
        partialUpdatedReply.setId(reply.getId());

        partialUpdatedReply.reviewComment(UPDATED_REVIEW_COMMENT);

        restReplyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReply.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReply))
            )
            .andExpect(status().isOk());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
        Reply testReply = replyList.get(replyList.size() - 1);
        assertThat(testReply.getDate()).isEqualTo(DEFAULT_DATE);
        assertThat(testReply.getReviewDate()).isEqualTo(DEFAULT_REVIEW_DATE);
        assertThat(testReply.getReviewComment()).isEqualTo(UPDATED_REVIEW_COMMENT);
    }

    @Test
    @Transactional
    void fullUpdateReplyWithPatch() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        int databaseSizeBeforeUpdate = replyRepository.findAll().size();

        // Update the reply using partial update
        Reply partialUpdatedReply = new Reply();
        partialUpdatedReply.setId(reply.getId());

        partialUpdatedReply.date(UPDATED_DATE).reviewDate(UPDATED_REVIEW_DATE).reviewComment(UPDATED_REVIEW_COMMENT);

        restReplyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReply.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReply))
            )
            .andExpect(status().isOk());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
        Reply testReply = replyList.get(replyList.size() - 1);
        assertThat(testReply.getDate()).isEqualTo(UPDATED_DATE);
        assertThat(testReply.getReviewDate()).isEqualTo(UPDATED_REVIEW_DATE);
        assertThat(testReply.getReviewComment()).isEqualTo(UPDATED_REVIEW_COMMENT);
    }

    @Test
    @Transactional
    void patchNonExistingReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, reply.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(reply))
            )
            .andExpect(status().isBadRequest());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(reply))
            )
            .andExpect(status().isBadRequest());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamReply() throws Exception {
        int databaseSizeBeforeUpdate = replyRepository.findAll().size();
        reply.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyMockMvc
            .perform(patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(reply)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Reply in the database
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteReply() throws Exception {
        // Initialize the database
        replyRepository.saveAndFlush(reply);

        int databaseSizeBeforeDelete = replyRepository.findAll().size();

        // Delete the reply
        restReplyMockMvc
            .perform(delete(ENTITY_API_URL_ID, reply.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<Reply> replyList = replyRepository.findAll();
        assertThat(replyList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
