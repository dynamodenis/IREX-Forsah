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
import org.irex.forsah.domain.Governorate;
import org.irex.forsah.repository.GovernorateRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link GovernorateResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class GovernorateResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/governorates";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private GovernorateRepository governorateRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restGovernorateMockMvc;

    private Governorate governorate;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Governorate createEntity(EntityManager em) {
        Governorate governorate = new Governorate().name(DEFAULT_NAME);
        return governorate;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Governorate createUpdatedEntity(EntityManager em) {
        Governorate governorate = new Governorate().name(UPDATED_NAME);
        return governorate;
    }

    @BeforeEach
    public void initTest() {
        governorate = createEntity(em);
    }

    @Test
    @Transactional
    void createGovernorate() throws Exception {
        int databaseSizeBeforeCreate = governorateRepository.findAll().size();
        // Create the Governorate
        restGovernorateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(governorate)))
            .andExpect(status().isCreated());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeCreate + 1);
        Governorate testGovernorate = governorateList.get(governorateList.size() - 1);
        assertThat(testGovernorate.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void createGovernorateWithExistingId() throws Exception {
        // Create the Governorate with an existing ID
        governorate.setId(1L);

        int databaseSizeBeforeCreate = governorateRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restGovernorateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(governorate)))
            .andExpect(status().isBadRequest());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = governorateRepository.findAll().size();
        // set the field null
        governorate.setName(null);

        // Create the Governorate, which fails.

        restGovernorateMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(governorate)))
            .andExpect(status().isBadRequest());

        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllGovernorates() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        // Get all the governorateList
        restGovernorateMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(governorate.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)));
    }

    @Test
    @Transactional
    void getGovernorate() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        // Get the governorate
        restGovernorateMockMvc
            .perform(get(ENTITY_API_URL_ID, governorate.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(governorate.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME));
    }

    @Test
    @Transactional
    void getNonExistingGovernorate() throws Exception {
        // Get the governorate
        restGovernorateMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingGovernorate() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();

        // Update the governorate
        Governorate updatedGovernorate = governorateRepository.findById(governorate.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedGovernorate are not directly saved in db
        em.detach(updatedGovernorate);
        updatedGovernorate.name(UPDATED_NAME);

        restGovernorateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedGovernorate.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedGovernorate))
            )
            .andExpect(status().isOk());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
        Governorate testGovernorate = governorateList.get(governorateList.size() - 1);
        assertThat(testGovernorate.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void putNonExistingGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, governorate.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(governorate))
            )
            .andExpect(status().isBadRequest());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(governorate))
            )
            .andExpect(status().isBadRequest());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(governorate)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateGovernorateWithPatch() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();

        // Update the governorate using partial update
        Governorate partialUpdatedGovernorate = new Governorate();
        partialUpdatedGovernorate.setId(governorate.getId());

        partialUpdatedGovernorate.name(UPDATED_NAME);

        restGovernorateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedGovernorate.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedGovernorate))
            )
            .andExpect(status().isOk());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
        Governorate testGovernorate = governorateList.get(governorateList.size() - 1);
        assertThat(testGovernorate.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void fullUpdateGovernorateWithPatch() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();

        // Update the governorate using partial update
        Governorate partialUpdatedGovernorate = new Governorate();
        partialUpdatedGovernorate.setId(governorate.getId());

        partialUpdatedGovernorate.name(UPDATED_NAME);

        restGovernorateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedGovernorate.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedGovernorate))
            )
            .andExpect(status().isOk());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
        Governorate testGovernorate = governorateList.get(governorateList.size() - 1);
        assertThat(testGovernorate.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void patchNonExistingGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, governorate.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(governorate))
            )
            .andExpect(status().isBadRequest());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(governorate))
            )
            .andExpect(status().isBadRequest());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamGovernorate() throws Exception {
        int databaseSizeBeforeUpdate = governorateRepository.findAll().size();
        governorate.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restGovernorateMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(governorate))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the Governorate in the database
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteGovernorate() throws Exception {
        // Initialize the database
        governorateRepository.saveAndFlush(governorate);

        int databaseSizeBeforeDelete = governorateRepository.findAll().size();

        // Delete the governorate
        restGovernorateMockMvc
            .perform(delete(ENTITY_API_URL_ID, governorate.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<Governorate> governorateList = governorateRepository.findAll();
        assertThat(governorateList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
