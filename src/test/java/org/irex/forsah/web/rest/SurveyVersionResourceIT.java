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
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link SurveyVersionResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class SurveyVersionResourceIT {

    private static final String DEFAULT_VERSION = "AAAAAAAAAA";
    private static final String UPDATED_VERSION = "BBBBBBBBBB";

    private static final LocalDate DEFAULT_VERSION_DATE = LocalDate.ofEpochDay(0L);
    private static final LocalDate UPDATED_VERSION_DATE = LocalDate.now(ZoneId.systemDefault());

    private static final String ENTITY_API_URL = "/api/survey-versions";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private SurveyVersionRepository surveyVersionRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restSurveyVersionMockMvc;

    private SurveyVersion surveyVersion;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static SurveyVersion createEntity(EntityManager em) {
        SurveyVersion surveyVersion = new SurveyVersion().version(DEFAULT_VERSION).versionDate(DEFAULT_VERSION_DATE);
        // Add required entity
        Survey survey;
        if (TestUtil.findAll(em, Survey.class).isEmpty()) {
            survey = SurveyResourceIT.createEntity(em);
            em.persist(survey);
            em.flush();
        } else {
            survey = TestUtil.findAll(em, Survey.class).get(0);
        }
        surveyVersion.setSurvey(survey);
        return surveyVersion;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static SurveyVersion createUpdatedEntity(EntityManager em) {
        SurveyVersion surveyVersion = new SurveyVersion().version(UPDATED_VERSION).versionDate(UPDATED_VERSION_DATE);
        // Add required entity
        Survey survey;
        if (TestUtil.findAll(em, Survey.class).isEmpty()) {
            survey = SurveyResourceIT.createUpdatedEntity(em);
            em.persist(survey);
            em.flush();
        } else {
            survey = TestUtil.findAll(em, Survey.class).get(0);
        }
        surveyVersion.setSurvey(survey);
        return surveyVersion;
    }

    @BeforeEach
    public void initTest() {
        surveyVersion = createEntity(em);
    }

    @Test
    @Transactional
    void createSurveyVersion() throws Exception {
        int databaseSizeBeforeCreate = surveyVersionRepository.findAll().size();
        // Create the SurveyVersion
        restSurveyVersionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyVersion)))
            .andExpect(status().isCreated());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeCreate + 1);
        SurveyVersion testSurveyVersion = surveyVersionList.get(surveyVersionList.size() - 1);
        assertThat(testSurveyVersion.getVersion()).isEqualTo(DEFAULT_VERSION);
        assertThat(testSurveyVersion.getVersionDate()).isEqualTo(DEFAULT_VERSION_DATE);
    }

    @Test
    @Transactional
    void createSurveyVersionWithExistingId() throws Exception {
        // Create the SurveyVersion with an existing ID
        surveyVersion.setId(1L);

        int databaseSizeBeforeCreate = surveyVersionRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restSurveyVersionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyVersion)))
            .andExpect(status().isBadRequest());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkVersionIsRequired() throws Exception {
        int databaseSizeBeforeTest = surveyVersionRepository.findAll().size();
        // set the field null
        surveyVersion.setVersion(null);

        // Create the SurveyVersion, which fails.

        restSurveyVersionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyVersion)))
            .andExpect(status().isBadRequest());

        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllSurveyVersions() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        // Get all the surveyVersionList
        restSurveyVersionMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(surveyVersion.getId().intValue())))
            .andExpect(jsonPath("$.[*].version").value(hasItem(DEFAULT_VERSION)))
            .andExpect(jsonPath("$.[*].versionDate").value(hasItem(DEFAULT_VERSION_DATE.toString())));
    }

    @Test
    @Transactional
    void getSurveyVersion() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        // Get the surveyVersion
        restSurveyVersionMockMvc
            .perform(get(ENTITY_API_URL_ID, surveyVersion.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(surveyVersion.getId().intValue()))
            .andExpect(jsonPath("$.version").value(DEFAULT_VERSION))
            .andExpect(jsonPath("$.versionDate").value(DEFAULT_VERSION_DATE.toString()));
    }

    @Test
    @Transactional
    void getNonExistingSurveyVersion() throws Exception {
        // Get the surveyVersion
        restSurveyVersionMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingSurveyVersion() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();

        // Update the surveyVersion
        SurveyVersion updatedSurveyVersion = surveyVersionRepository.findById(surveyVersion.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedSurveyVersion are not directly saved in db
        em.detach(updatedSurveyVersion);
        updatedSurveyVersion.version(UPDATED_VERSION).versionDate(UPDATED_VERSION_DATE);

        restSurveyVersionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedSurveyVersion.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedSurveyVersion))
            )
            .andExpect(status().isOk());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
        SurveyVersion testSurveyVersion = surveyVersionList.get(surveyVersionList.size() - 1);
        assertThat(testSurveyVersion.getVersion()).isEqualTo(UPDATED_VERSION);
        assertThat(testSurveyVersion.getVersionDate()).isEqualTo(UPDATED_VERSION_DATE);
    }

    @Test
    @Transactional
    void putNonExistingSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, surveyVersion.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(surveyVersion))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(surveyVersion))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyVersion)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateSurveyVersionWithPatch() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();

        // Update the surveyVersion using partial update
        SurveyVersion partialUpdatedSurveyVersion = new SurveyVersion();
        partialUpdatedSurveyVersion.setId(surveyVersion.getId());

        restSurveyVersionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedSurveyVersion.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedSurveyVersion))
            )
            .andExpect(status().isOk());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
        SurveyVersion testSurveyVersion = surveyVersionList.get(surveyVersionList.size() - 1);
        assertThat(testSurveyVersion.getVersion()).isEqualTo(DEFAULT_VERSION);
        assertThat(testSurveyVersion.getVersionDate()).isEqualTo(DEFAULT_VERSION_DATE);
    }

    @Test
    @Transactional
    void fullUpdateSurveyVersionWithPatch() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();

        // Update the surveyVersion using partial update
        SurveyVersion partialUpdatedSurveyVersion = new SurveyVersion();
        partialUpdatedSurveyVersion.setId(surveyVersion.getId());

        partialUpdatedSurveyVersion.version(UPDATED_VERSION).versionDate(UPDATED_VERSION_DATE);

        restSurveyVersionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedSurveyVersion.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedSurveyVersion))
            )
            .andExpect(status().isOk());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
        SurveyVersion testSurveyVersion = surveyVersionList.get(surveyVersionList.size() - 1);
        assertThat(testSurveyVersion.getVersion()).isEqualTo(UPDATED_VERSION);
        assertThat(testSurveyVersion.getVersionDate()).isEqualTo(UPDATED_VERSION_DATE);
    }

    @Test
    @Transactional
    void patchNonExistingSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, surveyVersion.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(surveyVersion))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(surveyVersion))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamSurveyVersion() throws Exception {
        int databaseSizeBeforeUpdate = surveyVersionRepository.findAll().size();
        surveyVersion.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyVersionMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(surveyVersion))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the SurveyVersion in the database
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteSurveyVersion() throws Exception {
        // Initialize the database
        surveyVersionRepository.saveAndFlush(surveyVersion);

        int databaseSizeBeforeDelete = surveyVersionRepository.findAll().size();

        // Delete the surveyVersion
        restSurveyVersionMockMvc
            .perform(delete(ENTITY_API_URL_ID, surveyVersion.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<SurveyVersion> surveyVersionList = surveyVersionRepository.findAll();
        assertThat(surveyVersionList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
