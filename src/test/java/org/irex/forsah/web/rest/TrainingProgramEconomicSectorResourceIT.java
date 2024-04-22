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
import org.irex.forsah.domain.TrainingProgramEconomicSector;
import org.irex.forsah.repository.TrainingProgramEconomicSectorRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link TrainingProgramEconomicSectorResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class TrainingProgramEconomicSectorResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/training-program-economic-sectors";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private TrainingProgramEconomicSectorRepository trainingProgramEconomicSectorRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restTrainingProgramEconomicSectorMockMvc;

    private TrainingProgramEconomicSector trainingProgramEconomicSector;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static TrainingProgramEconomicSector createEntity(EntityManager em) {
        TrainingProgramEconomicSector trainingProgramEconomicSector = new TrainingProgramEconomicSector().name(DEFAULT_NAME);
        return trainingProgramEconomicSector;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static TrainingProgramEconomicSector createUpdatedEntity(EntityManager em) {
        TrainingProgramEconomicSector trainingProgramEconomicSector = new TrainingProgramEconomicSector().name(UPDATED_NAME);
        return trainingProgramEconomicSector;
    }

    @BeforeEach
    public void initTest() {
        trainingProgramEconomicSector = createEntity(em);
    }

    @Test
    @Transactional
    void createTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeCreate = trainingProgramEconomicSectorRepository.findAll().size();
        // Create the TrainingProgramEconomicSector
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isCreated());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeCreate + 1);
        TrainingProgramEconomicSector testTrainingProgramEconomicSector = trainingProgramEconomicSectorList.get(
            trainingProgramEconomicSectorList.size() - 1
        );
        assertThat(testTrainingProgramEconomicSector.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void createTrainingProgramEconomicSectorWithExistingId() throws Exception {
        // Create the TrainingProgramEconomicSector with an existing ID
        trainingProgramEconomicSector.setId(1L);

        int databaseSizeBeforeCreate = trainingProgramEconomicSectorRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = trainingProgramEconomicSectorRepository.findAll().size();
        // set the field null
        trainingProgramEconomicSector.setName(null);

        // Create the TrainingProgramEconomicSector, which fails.

        restTrainingProgramEconomicSectorMockMvc
            .perform(
                post(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllTrainingProgramEconomicSectors() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        // Get all the trainingProgramEconomicSectorList
        restTrainingProgramEconomicSectorMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(trainingProgramEconomicSector.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)));
    }

    @Test
    @Transactional
    void getTrainingProgramEconomicSector() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        // Get the trainingProgramEconomicSector
        restTrainingProgramEconomicSectorMockMvc
            .perform(get(ENTITY_API_URL_ID, trainingProgramEconomicSector.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(trainingProgramEconomicSector.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME));
    }

    @Test
    @Transactional
    void getNonExistingTrainingProgramEconomicSector() throws Exception {
        // Get the trainingProgramEconomicSector
        restTrainingProgramEconomicSectorMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingTrainingProgramEconomicSector() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();

        // Update the trainingProgramEconomicSector
        TrainingProgramEconomicSector updatedTrainingProgramEconomicSector = trainingProgramEconomicSectorRepository
            .findById(trainingProgramEconomicSector.getId())
            .orElseThrow();
        // Disconnect from session so that the updates on updatedTrainingProgramEconomicSector are not directly saved in db
        em.detach(updatedTrainingProgramEconomicSector);
        updatedTrainingProgramEconomicSector.name(UPDATED_NAME);

        restTrainingProgramEconomicSectorMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedTrainingProgramEconomicSector.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedTrainingProgramEconomicSector))
            )
            .andExpect(status().isOk());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
        TrainingProgramEconomicSector testTrainingProgramEconomicSector = trainingProgramEconomicSectorList.get(
            trainingProgramEconomicSectorList.size() - 1
        );
        assertThat(testTrainingProgramEconomicSector.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void putNonExistingTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                put(ENTITY_API_URL_ID, trainingProgramEconomicSector.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                put(ENTITY_API_URL)
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateTrainingProgramEconomicSectorWithPatch() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();

        // Update the trainingProgramEconomicSector using partial update
        TrainingProgramEconomicSector partialUpdatedTrainingProgramEconomicSector = new TrainingProgramEconomicSector();
        partialUpdatedTrainingProgramEconomicSector.setId(trainingProgramEconomicSector.getId());

        partialUpdatedTrainingProgramEconomicSector.name(UPDATED_NAME);

        restTrainingProgramEconomicSectorMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedTrainingProgramEconomicSector.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedTrainingProgramEconomicSector))
            )
            .andExpect(status().isOk());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
        TrainingProgramEconomicSector testTrainingProgramEconomicSector = trainingProgramEconomicSectorList.get(
            trainingProgramEconomicSectorList.size() - 1
        );
        assertThat(testTrainingProgramEconomicSector.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void fullUpdateTrainingProgramEconomicSectorWithPatch() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();

        // Update the trainingProgramEconomicSector using partial update
        TrainingProgramEconomicSector partialUpdatedTrainingProgramEconomicSector = new TrainingProgramEconomicSector();
        partialUpdatedTrainingProgramEconomicSector.setId(trainingProgramEconomicSector.getId());

        partialUpdatedTrainingProgramEconomicSector.name(UPDATED_NAME);

        restTrainingProgramEconomicSectorMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedTrainingProgramEconomicSector.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedTrainingProgramEconomicSector))
            )
            .andExpect(status().isOk());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
        TrainingProgramEconomicSector testTrainingProgramEconomicSector = trainingProgramEconomicSectorList.get(
            trainingProgramEconomicSectorList.size() - 1
        );
        assertThat(testTrainingProgramEconomicSector.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void patchNonExistingTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, trainingProgramEconomicSector.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isBadRequest());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamTrainingProgramEconomicSector() throws Exception {
        int databaseSizeBeforeUpdate = trainingProgramEconomicSectorRepository.findAll().size();
        trainingProgramEconomicSector.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restTrainingProgramEconomicSectorMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(trainingProgramEconomicSector))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the TrainingProgramEconomicSector in the database
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteTrainingProgramEconomicSector() throws Exception {
        // Initialize the database
        trainingProgramEconomicSectorRepository.saveAndFlush(trainingProgramEconomicSector);

        int databaseSizeBeforeDelete = trainingProgramEconomicSectorRepository.findAll().size();

        // Delete the trainingProgramEconomicSector
        restTrainingProgramEconomicSectorMockMvc
            .perform(delete(ENTITY_API_URL_ID, trainingProgramEconomicSector.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<TrainingProgramEconomicSector> trainingProgramEconomicSectorList = trainingProgramEconomicSectorRepository.findAll();
        assertThat(trainingProgramEconomicSectorList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
