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
import org.irex.forsah.domain.ReplyState;
import org.irex.forsah.repository.ReplyStateRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link ReplyStateResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class ReplyStateResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final Boolean DEFAULT_ACTIVE = false;
    private static final Boolean UPDATED_ACTIVE = true;

    private static final String ENTITY_API_URL = "/api/reply-states";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ReplyStateRepository replyStateRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restReplyStateMockMvc;

    private ReplyState replyState;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyState createEntity(EntityManager em) {
        ReplyState replyState = new ReplyState().name(DEFAULT_NAME).active(DEFAULT_ACTIVE);
        return replyState;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ReplyState createUpdatedEntity(EntityManager em) {
        ReplyState replyState = new ReplyState().name(UPDATED_NAME).active(UPDATED_ACTIVE);
        return replyState;
    }

    @BeforeEach
    public void initTest() {
        replyState = createEntity(em);
    }

    @Test
    @Transactional
    void createReplyState() throws Exception {
        int databaseSizeBeforeCreate = replyStateRepository.findAll().size();
        // Create the ReplyState
        restReplyStateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyState)))
            .andExpect(status().isCreated());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeCreate + 1);
        ReplyState testReplyState = replyStateList.get(replyStateList.size() - 1);
        assertThat(testReplyState.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testReplyState.getActive()).isEqualTo(DEFAULT_ACTIVE);
    }

    @Test
    @Transactional
    void createReplyStateWithExistingId() throws Exception {
        // Create the ReplyState with an existing ID
        replyState.setId(1L);

        int databaseSizeBeforeCreate = replyStateRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restReplyStateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyState)))
            .andExpect(status().isBadRequest());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = replyStateRepository.findAll().size();
        // set the field null
        replyState.setName(null);

        // Create the ReplyState, which fails.

        restReplyStateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyState)))
            .andExpect(status().isBadRequest());

        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkActiveIsRequired() throws Exception {
        int databaseSizeBeforeTest = replyStateRepository.findAll().size();
        // set the field null
        replyState.setActive(null);

        // Create the ReplyState, which fails.

        restReplyStateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyState)))
            .andExpect(status().isBadRequest());

        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllReplyStates() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        // Get all the replyStateList
        restReplyStateMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(replyState.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].active").value(hasItem(DEFAULT_ACTIVE.booleanValue())));
    }

    @Test
    @Transactional
    void getReplyState() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        // Get the replyState
        restReplyStateMockMvc
            .perform(get(ENTITY_API_URL_ID, replyState.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(replyState.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME))
            .andExpect(jsonPath("$.active").value(DEFAULT_ACTIVE.booleanValue()));
    }

    @Test
    @Transactional
    void getNonExistingReplyState() throws Exception {
        // Get the replyState
        restReplyStateMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingReplyState() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();

        // Update the replyState
        ReplyState updatedReplyState = replyStateRepository.findById(replyState.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedReplyState are not directly saved in db
        em.detach(updatedReplyState);
        updatedReplyState.name(UPDATED_NAME).active(UPDATED_ACTIVE);

        restReplyStateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedReplyState.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedReplyState))
            )
            .andExpect(status().isOk());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
        ReplyState testReplyState = replyStateList.get(replyStateList.size() - 1);
        assertThat(testReplyState.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testReplyState.getActive()).isEqualTo(UPDATED_ACTIVE);
    }

    @Test
    @Transactional
    void putNonExistingReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, replyState.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyState))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(replyState))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(replyState)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateReplyStateWithPatch() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();

        // Update the replyState using partial update
        ReplyState partialUpdatedReplyState = new ReplyState();
        partialUpdatedReplyState.setId(replyState.getId());

        partialUpdatedReplyState.active(UPDATED_ACTIVE);

        restReplyStateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyState.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyState))
            )
            .andExpect(status().isOk());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
        ReplyState testReplyState = replyStateList.get(replyStateList.size() - 1);
        assertThat(testReplyState.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testReplyState.getActive()).isEqualTo(UPDATED_ACTIVE);
    }

    @Test
    @Transactional
    void fullUpdateReplyStateWithPatch() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();

        // Update the replyState using partial update
        ReplyState partialUpdatedReplyState = new ReplyState();
        partialUpdatedReplyState.setId(replyState.getId());

        partialUpdatedReplyState.name(UPDATED_NAME).active(UPDATED_ACTIVE);

        restReplyStateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedReplyState.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedReplyState))
            )
            .andExpect(status().isOk());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
        ReplyState testReplyState = replyStateList.get(replyStateList.size() - 1);
        assertThat(testReplyState.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testReplyState.getActive()).isEqualTo(UPDATED_ACTIVE);
    }

    @Test
    @Transactional
    void patchNonExistingReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, replyState.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyState))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(replyState))
            )
            .andExpect(status().isBadRequest());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamReplyState() throws Exception {
        int databaseSizeBeforeUpdate = replyStateRepository.findAll().size();
        replyState.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restReplyStateMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(replyState))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the ReplyState in the database
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteReplyState() throws Exception {
        // Initialize the database
        replyStateRepository.saveAndFlush(replyState);

        int databaseSizeBeforeDelete = replyStateRepository.findAll().size();

        // Delete the replyState
        restReplyStateMockMvc
            .perform(delete(ENTITY_API_URL_ID, replyState.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<ReplyState> replyStateList = replyStateRepository.findAll();
        assertThat(replyStateList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
