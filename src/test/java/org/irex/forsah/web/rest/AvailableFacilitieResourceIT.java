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
import org.irex.forsah.domain.AvailableFacilitie;
import org.irex.forsah.repository.AvailableFacilitieRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link AvailableFacilitieResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class AvailableFacilitieResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/available-facilities";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private AvailableFacilitieRepository availableFacilitieRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restAvailableFacilitieMockMvc;

    private AvailableFacilitie availableFacilitie;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static AvailableFacilitie createEntity(EntityManager em) {
        AvailableFacilitie availableFacilitie = new AvailableFacilitie().name(DEFAULT_NAME);
        return availableFacilitie;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static AvailableFacilitie createUpdatedEntity(EntityManager em) {
        AvailableFacilitie availableFacilitie = new AvailableFacilitie().name(UPDATED_NAME);
        return availableFacilitie;
    }

    @BeforeEach
    public void initTest() {
        availableFacilitie = createEntity(em);
    }

    @Test
    @Transactional
    void createAvailableFacilitie() throws Exception {
        int databaseSizeBeforeCreate = availableFacilitieRepository.findAll().size();
        // Create the AvailableFacilitie
        restAvailableFacilitieMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isCreated());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeCreate + 1);
        AvailableFacilitie testAvailableFacilitie = availableFacilitieList.get(availableFacilitieList.size() - 1);
        assertThat(testAvailableFacilitie.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void createAvailableFacilitieWithExistingId() throws Exception {
        // Create the AvailableFacilitie with an existing ID
        availableFacilitie.setId(1L);

        int databaseSizeBeforeCreate = availableFacilitieRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restAvailableFacilitieMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = availableFacilitieRepository.findAll().size();
        // set the field null
        availableFacilitie.setName(null);

        // Create the AvailableFacilitie, which fails.

        restAvailableFacilitieMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllAvailableFacilities() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        // Get all the availableFacilitieList
        restAvailableFacilitieMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(availableFacilitie.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)));
    }

    @Test
    @Transactional
    void getAvailableFacilitie() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        // Get the availableFacilitie
        restAvailableFacilitieMockMvc
            .perform(get(ENTITY_API_URL_ID, availableFacilitie.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(availableFacilitie.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME));
    }

    @Test
    @Transactional
    void getNonExistingAvailableFacilitie() throws Exception {
        // Get the availableFacilitie
        restAvailableFacilitieMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingAvailableFacilitie() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();

        // Update the availableFacilitie
        AvailableFacilitie updatedAvailableFacilitie = availableFacilitieRepository.findById(availableFacilitie.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedAvailableFacilitie are not directly saved in db
        em.detach(updatedAvailableFacilitie);
        updatedAvailableFacilitie.name(UPDATED_NAME);

        restAvailableFacilitieMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedAvailableFacilitie.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedAvailableFacilitie))
            )
            .andExpect(status().isOk());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
        AvailableFacilitie testAvailableFacilitie = availableFacilitieList.get(availableFacilitieList.size() - 1);
        assertThat(testAvailableFacilitie.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void putNonExistingAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                put(ENTITY_API_URL_ID, availableFacilitie.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateAvailableFacilitieWithPatch() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();

        // Update the availableFacilitie using partial update
        AvailableFacilitie partialUpdatedAvailableFacilitie = new AvailableFacilitie();
        partialUpdatedAvailableFacilitie.setId(availableFacilitie.getId());

        restAvailableFacilitieMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedAvailableFacilitie.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedAvailableFacilitie))
            )
            .andExpect(status().isOk());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
        AvailableFacilitie testAvailableFacilitie = availableFacilitieList.get(availableFacilitieList.size() - 1);
        assertThat(testAvailableFacilitie.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void fullUpdateAvailableFacilitieWithPatch() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();

        // Update the availableFacilitie using partial update
        AvailableFacilitie partialUpdatedAvailableFacilitie = new AvailableFacilitie();
        partialUpdatedAvailableFacilitie.setId(availableFacilitie.getId());

        partialUpdatedAvailableFacilitie.name(UPDATED_NAME);

        restAvailableFacilitieMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedAvailableFacilitie.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedAvailableFacilitie))
            )
            .andExpect(status().isOk());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
        AvailableFacilitie testAvailableFacilitie = availableFacilitieList.get(availableFacilitieList.size() - 1);
        assertThat(testAvailableFacilitie.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void patchNonExistingAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, availableFacilitie.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isBadRequest());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamAvailableFacilitie() throws Exception {
        int databaseSizeBeforeUpdate = availableFacilitieRepository.findAll().size();
        availableFacilitie.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAvailableFacilitieMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(availableFacilitie))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the AvailableFacilitie in the database
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteAvailableFacilitie() throws Exception {
        // Initialize the database
        availableFacilitieRepository.saveAndFlush(availableFacilitie);

        int databaseSizeBeforeDelete = availableFacilitieRepository.findAll().size();

        // Delete the availableFacilitie
        restAvailableFacilitieMockMvc
            .perform(delete(ENTITY_API_URL_ID, availableFacilitie.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<AvailableFacilitie> availableFacilitieList = availableFacilitieRepository.findAll();
        assertThat(availableFacilitieList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
