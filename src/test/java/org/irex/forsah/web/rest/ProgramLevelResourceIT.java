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
import org.irex.forsah.domain.ProgramLevel;
import org.irex.forsah.repository.ProgramLevelRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link ProgramLevelResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class ProgramLevelResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/program-levels";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ProgramLevelRepository programLevelRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restProgramLevelMockMvc;

    private ProgramLevel programLevel;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ProgramLevel createEntity(EntityManager em) {
        ProgramLevel programLevel = new ProgramLevel().name(DEFAULT_NAME);
        return programLevel;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static ProgramLevel createUpdatedEntity(EntityManager em) {
        ProgramLevel programLevel = new ProgramLevel().name(UPDATED_NAME);
        return programLevel;
    }

    @BeforeEach
    public void initTest() {
        programLevel = createEntity(em);
    }

    @Test
    @Transactional
    void createProgramLevel() throws Exception {
        int databaseSizeBeforeCreate = programLevelRepository.findAll().size();
        // Create the ProgramLevel
        restProgramLevelMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(programLevel)))
            .andExpect(status().isCreated());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeCreate + 1);
        ProgramLevel testProgramLevel = programLevelList.get(programLevelList.size() - 1);
        assertThat(testProgramLevel.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void createProgramLevelWithExistingId() throws Exception {
        // Create the ProgramLevel with an existing ID
        programLevel.setId(1L);

        int databaseSizeBeforeCreate = programLevelRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restProgramLevelMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(programLevel)))
            .andExpect(status().isBadRequest());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = programLevelRepository.findAll().size();
        // set the field null
        programLevel.setName(null);

        // Create the ProgramLevel, which fails.

        restProgramLevelMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(programLevel)))
            .andExpect(status().isBadRequest());

        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllProgramLevels() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        // Get all the programLevelList
        restProgramLevelMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(programLevel.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)));
    }

    @Test
    @Transactional
    void getProgramLevel() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        // Get the programLevel
        restProgramLevelMockMvc
            .perform(get(ENTITY_API_URL_ID, programLevel.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(programLevel.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME));
    }

    @Test
    @Transactional
    void getNonExistingProgramLevel() throws Exception {
        // Get the programLevel
        restProgramLevelMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingProgramLevel() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();

        // Update the programLevel
        ProgramLevel updatedProgramLevel = programLevelRepository.findById(programLevel.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedProgramLevel are not directly saved in db
        em.detach(updatedProgramLevel);
        updatedProgramLevel.name(UPDATED_NAME);

        restProgramLevelMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedProgramLevel.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedProgramLevel))
            )
            .andExpect(status().isOk());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
        ProgramLevel testProgramLevel = programLevelList.get(programLevelList.size() - 1);
        assertThat(testProgramLevel.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void putNonExistingProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(
                put(ENTITY_API_URL_ID, programLevel.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(programLevel))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(programLevel))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(programLevel)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateProgramLevelWithPatch() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();

        // Update the programLevel using partial update
        ProgramLevel partialUpdatedProgramLevel = new ProgramLevel();
        partialUpdatedProgramLevel.setId(programLevel.getId());

        restProgramLevelMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedProgramLevel.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedProgramLevel))
            )
            .andExpect(status().isOk());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
        ProgramLevel testProgramLevel = programLevelList.get(programLevelList.size() - 1);
        assertThat(testProgramLevel.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void fullUpdateProgramLevelWithPatch() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();

        // Update the programLevel using partial update
        ProgramLevel partialUpdatedProgramLevel = new ProgramLevel();
        partialUpdatedProgramLevel.setId(programLevel.getId());

        partialUpdatedProgramLevel.name(UPDATED_NAME);

        restProgramLevelMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedProgramLevel.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedProgramLevel))
            )
            .andExpect(status().isOk());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
        ProgramLevel testProgramLevel = programLevelList.get(programLevelList.size() - 1);
        assertThat(testProgramLevel.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void patchNonExistingProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, programLevel.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(programLevel))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(programLevel))
            )
            .andExpect(status().isBadRequest());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamProgramLevel() throws Exception {
        int databaseSizeBeforeUpdate = programLevelRepository.findAll().size();
        programLevel.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restProgramLevelMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(programLevel))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the ProgramLevel in the database
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteProgramLevel() throws Exception {
        // Initialize the database
        programLevelRepository.saveAndFlush(programLevel);

        int databaseSizeBeforeDelete = programLevelRepository.findAll().size();

        // Delete the programLevel
        restProgramLevelMockMvc
            .perform(delete(ENTITY_API_URL_ID, programLevel.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<ProgramLevel> programLevelList = programLevelRepository.findAll();
        assertThat(programLevelList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
