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
import org.irex.forsah.domain.AccreditationBody;
import org.irex.forsah.repository.AccreditationBodyRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link AccreditationBodyResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class AccreditationBodyResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/accreditation-bodies";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private AccreditationBodyRepository accreditationBodyRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restAccreditationBodyMockMvc;

    private AccreditationBody accreditationBody;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static AccreditationBody createEntity(EntityManager em) {
        AccreditationBody accreditationBody = new AccreditationBody().name(DEFAULT_NAME);
        return accreditationBody;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static AccreditationBody createUpdatedEntity(EntityManager em) {
        AccreditationBody accreditationBody = new AccreditationBody().name(UPDATED_NAME);
        return accreditationBody;
    }

    @BeforeEach
    public void initTest() {
        accreditationBody = createEntity(em);
    }

    @Test
    @Transactional
    void createAccreditationBody() throws Exception {
        int databaseSizeBeforeCreate = accreditationBodyRepository.findAll().size();
        // Create the AccreditationBody
        restAccreditationBodyMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isCreated());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeCreate + 1);
        AccreditationBody testAccreditationBody = accreditationBodyList.get(accreditationBodyList.size() - 1);
        assertThat(testAccreditationBody.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void createAccreditationBodyWithExistingId() throws Exception {
        // Create the AccreditationBody with an existing ID
        accreditationBody.setId(1L);

        int databaseSizeBeforeCreate = accreditationBodyRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restAccreditationBodyMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = accreditationBodyRepository.findAll().size();
        // set the field null
        accreditationBody.setName(null);

        // Create the AccreditationBody, which fails.

        restAccreditationBodyMockMvc
            .perform(
                post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllAccreditationBodies() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        // Get all the accreditationBodyList
        restAccreditationBodyMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(accreditationBody.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)));
    }

    @Test
    @Transactional
    void getAccreditationBody() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        // Get the accreditationBody
        restAccreditationBodyMockMvc
            .perform(get(ENTITY_API_URL_ID, accreditationBody.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(accreditationBody.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME));
    }

    @Test
    @Transactional
    void getNonExistingAccreditationBody() throws Exception {
        // Get the accreditationBody
        restAccreditationBodyMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingAccreditationBody() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();

        // Update the accreditationBody
        AccreditationBody updatedAccreditationBody = accreditationBodyRepository.findById(accreditationBody.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedAccreditationBody are not directly saved in db
        em.detach(updatedAccreditationBody);
        updatedAccreditationBody.name(UPDATED_NAME);

        restAccreditationBodyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedAccreditationBody.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedAccreditationBody))
            )
            .andExpect(status().isOk());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
        AccreditationBody testAccreditationBody = accreditationBodyList.get(accreditationBodyList.size() - 1);
        assertThat(testAccreditationBody.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void putNonExistingAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, accreditationBody.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateAccreditationBodyWithPatch() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();

        // Update the accreditationBody using partial update
        AccreditationBody partialUpdatedAccreditationBody = new AccreditationBody();
        partialUpdatedAccreditationBody.setId(accreditationBody.getId());

        restAccreditationBodyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedAccreditationBody.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedAccreditationBody))
            )
            .andExpect(status().isOk());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
        AccreditationBody testAccreditationBody = accreditationBodyList.get(accreditationBodyList.size() - 1);
        assertThat(testAccreditationBody.getName()).isEqualTo(DEFAULT_NAME);
    }

    @Test
    @Transactional
    void fullUpdateAccreditationBodyWithPatch() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();

        // Update the accreditationBody using partial update
        AccreditationBody partialUpdatedAccreditationBody = new AccreditationBody();
        partialUpdatedAccreditationBody.setId(accreditationBody.getId());

        partialUpdatedAccreditationBody.name(UPDATED_NAME);

        restAccreditationBodyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedAccreditationBody.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedAccreditationBody))
            )
            .andExpect(status().isOk());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
        AccreditationBody testAccreditationBody = accreditationBodyList.get(accreditationBodyList.size() - 1);
        assertThat(testAccreditationBody.getName()).isEqualTo(UPDATED_NAME);
    }

    @Test
    @Transactional
    void patchNonExistingAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, accreditationBody.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isBadRequest());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamAccreditationBody() throws Exception {
        int databaseSizeBeforeUpdate = accreditationBodyRepository.findAll().size();
        accreditationBody.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restAccreditationBodyMockMvc
            .perform(
                patch(ENTITY_API_URL)
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(accreditationBody))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the AccreditationBody in the database
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteAccreditationBody() throws Exception {
        // Initialize the database
        accreditationBodyRepository.saveAndFlush(accreditationBody);

        int databaseSizeBeforeDelete = accreditationBodyRepository.findAll().size();

        // Delete the accreditationBody
        restAccreditationBodyMockMvc
            .perform(delete(ENTITY_API_URL_ID, accreditationBody.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<AccreditationBody> accreditationBodyList = accreditationBodyRepository.findAll();
        assertThat(accreditationBodyList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
