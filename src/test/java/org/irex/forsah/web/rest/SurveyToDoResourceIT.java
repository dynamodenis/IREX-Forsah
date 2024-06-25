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
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.SurveyToDoRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link SurveyToDoResource} REST controller.
 */
@IntegrationTest
@AutoConfigureMockMvc
@WithMockUser
class SurveyToDoResourceIT {

    private static final String DEFAULT_STATUS = "AAAAAAAAAA";
    private static final String UPDATED_STATUS = "BBBBBBBBBB";

    private static final String DEFAULT_LINK = "AAAAAAAAAA";
    private static final String UPDATED_LINK = "BBBBBBBBBB";

    private static final Integer DEFAULT_LOCATOR_ID = 1;
    private static final Integer UPDATED_LOCATOR_ID = 2;

    private static final String DEFAULT_COMMENT = "AAAAAAAAAA";
    private static final String UPDATED_COMMENT = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/survey-to-dos";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private SurveyToDoRepository surveyToDoRepository;
    
    @Autowired
    private SurveyRepository surveyRepository;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restSurveyToDoMockMvc;

    private SurveyToDo surveyToDo;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static SurveyToDo createEntity(EntityManager em) {
        SurveyToDo surveyToDo = new SurveyToDo()
            .status(DEFAULT_STATUS)
            .link(DEFAULT_LINK)
            .locatorId(DEFAULT_LOCATOR_ID)
            .comment(DEFAULT_COMMENT);
        return surveyToDo;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static SurveyToDo createUpdatedEntity(EntityManager em) {
        SurveyToDo surveyToDo = new SurveyToDo()
            .status(UPDATED_STATUS)
            .link(UPDATED_LINK)
            .locatorId(UPDATED_LOCATOR_ID)
            .comment(UPDATED_COMMENT);
        return surveyToDo;
    }

    @BeforeEach
    public void initTest() {
        surveyToDo = createEntity(em);
    }

    @Test
    @Transactional
    void createSurveyToDo() throws Exception {
        int databaseSizeBeforeCreate = surveyToDoRepository.findAll().size();
        
        // Create the Survey of ToDo
        Survey survey = new Survey();
        survey.setPublicLink("http://localhost:8080/api/surveys/1");
        survey.setIdCode("321321");
        survey.setName("Survey Name");
        surveyRepository.saveAndFlush(survey);

        surveyToDo.setSurvey(survey);
        // Create the SurveyToDo
        restSurveyToDoMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyToDo)))
            .andExpect(status().isCreated());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeCreate + 1);
        SurveyToDo testSurveyToDo = surveyToDoList.get(surveyToDoList.size() - 1);
        assertThat(testSurveyToDo.getStatus()).isEqualTo(DEFAULT_STATUS);
        assertThat(testSurveyToDo.getLocatorId()).isEqualTo(DEFAULT_LOCATOR_ID);
        assertThat(testSurveyToDo.getComment()).isEqualTo(DEFAULT_COMMENT);
    }

    @Test
    @Transactional
    void createSurveyToDoWithExistingId() throws Exception {
        // Create the SurveyToDo with an existing ID
        surveyToDo.setId(1L);

        int databaseSizeBeforeCreate = surveyToDoRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restSurveyToDoMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyToDo)))
            .andExpect(status().isBadRequest());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkStatusIsRequired() throws Exception {
        int databaseSizeBeforeTest = surveyToDoRepository.findAll().size();
        // set the field null
        surveyToDo.setStatus(null);

        // Create the SurveyToDo, which fails.

        restSurveyToDoMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyToDo)))
            .andExpect(status().isBadRequest());

        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void checkLocatorIdIsRequired() throws Exception {
        int databaseSizeBeforeTest = surveyToDoRepository.findAll().size();
        // set the field null
        surveyToDo.setLocatorId(null);

        // Create the SurveyToDo, which fails.

        restSurveyToDoMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyToDo)))
            .andExpect(status().isBadRequest());

        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllSurveyToDos() throws Exception {
        // Initialize the database
        surveyToDoRepository.saveAndFlush(surveyToDo);

        // Get all the surveyToDoList
        restSurveyToDoMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(surveyToDo.getId().intValue())))
            .andExpect(jsonPath("$.[*].status").value(hasItem(DEFAULT_STATUS)))
            .andExpect(jsonPath("$.[*].link").value(hasItem(DEFAULT_LINK)))
            .andExpect(jsonPath("$.[*].locatorId").value(hasItem(DEFAULT_LOCATOR_ID)))
            .andExpect(jsonPath("$.[*].comment").value(hasItem(DEFAULT_COMMENT)));
    }

    @Test
    @Transactional
    void getSurveyToDo() throws Exception {
        // Initialize the database
        surveyToDoRepository.saveAndFlush(surveyToDo);

        // Get the surveyToDo
        restSurveyToDoMockMvc
            .perform(get(ENTITY_API_URL_ID, surveyToDo.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(surveyToDo.getId().intValue()))
            .andExpect(jsonPath("$.status").value(DEFAULT_STATUS))
            .andExpect(jsonPath("$.link").value(DEFAULT_LINK))
            .andExpect(jsonPath("$.locatorId").value(DEFAULT_LOCATOR_ID))
            .andExpect(jsonPath("$.comment").value(DEFAULT_COMMENT));
    }

    @Test
    @Transactional
    void getNonExistingSurveyToDo() throws Exception {
        // Get the surveyToDo
        restSurveyToDoMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingSurveyToDo() throws Exception {
        // Initialize the database
        // Create the Survey of ToDo
        Survey survey = new Survey();
        survey.setPublicLink("http://localhost:8080/api/surveys/1");
        survey.setIdCode("321321");
        survey.setName("Survey Name");
        surveyRepository.saveAndFlush(survey);

        surveyToDo.setSurvey(survey);
        surveyToDoRepository.saveAndFlush(surveyToDo);

        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();

        // Update the surveyToDo
        SurveyToDo updatedSurveyToDo = surveyToDoRepository.findById(surveyToDo.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedSurveyToDo are not directly saved in db
        em.detach(updatedSurveyToDo);
        updatedSurveyToDo.status(UPDATED_STATUS).link(UPDATED_LINK).locatorId(UPDATED_LOCATOR_ID).comment(UPDATED_COMMENT);
        updatedSurveyToDo.setSurvey(survey);

        restSurveyToDoMockMvc
            .perform(
                put(ENTITY_API_URL_ID, updatedSurveyToDo.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(updatedSurveyToDo))
            )
            .andExpect(status().isOk());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
        SurveyToDo testSurveyToDo = surveyToDoList.get(surveyToDoList.size() - 1);
        assertThat(testSurveyToDo.getStatus()).isEqualTo(UPDATED_STATUS);
        assertThat(testSurveyToDo.getLocatorId()).isEqualTo(UPDATED_LOCATOR_ID);
        assertThat(testSurveyToDo.getComment()).isEqualTo(UPDATED_COMMENT);
    }

    @Test
    @Transactional
    void putNonExistingSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(
                put(ENTITY_API_URL_ID, surveyToDo.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(surveyToDo))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(surveyToDo))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(surveyToDo)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateSurveyToDoWithPatch() throws Exception {
        // Initialize the database
        // Create the Survey of ToDo
        Survey survey = new Survey();
        survey.setPublicLink("http://localhost:8080/api/surveys/1");
        survey.setIdCode("321321");
        survey.setName("Survey Name");
        surveyRepository.saveAndFlush(survey);

        surveyToDo.setSurvey(survey);
        surveyToDoRepository.saveAndFlush(surveyToDo);

        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();

        // Update the surveyToDo using partial update
        SurveyToDo partialUpdatedSurveyToDo = new SurveyToDo();
        partialUpdatedSurveyToDo.setId(surveyToDo.getId());

        partialUpdatedSurveyToDo.comment(UPDATED_COMMENT);
        partialUpdatedSurveyToDo.setSurvey(survey);

        restSurveyToDoMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedSurveyToDo.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedSurveyToDo))
            )
            .andExpect(status().isOk());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
        SurveyToDo testSurveyToDo = surveyToDoList.get(surveyToDoList.size() - 1);
        assertThat(testSurveyToDo.getStatus()).isEqualTo(DEFAULT_STATUS);
        assertThat(testSurveyToDo.getLocatorId()).isEqualTo(DEFAULT_LOCATOR_ID);
        assertThat(testSurveyToDo.getComment()).isEqualTo(UPDATED_COMMENT);
    }

    @Test
    @Transactional
    void fullUpdateSurveyToDoWithPatch() throws Exception {
        // Initialize the database
        // Create the Survey of ToDo
        Survey survey = new Survey();
        survey.setPublicLink("http://localhost:8080/api/surveys/1");
        survey.setIdCode("321321");
        survey.setName("Survey Name");
        surveyRepository.saveAndFlush(survey);
        
        surveyToDo.setSurvey(survey);
        surveyToDoRepository.saveAndFlush(surveyToDo);

        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();

        // Update the surveyToDo using partial update
        SurveyToDo partialUpdatedSurveyToDo = new SurveyToDo();
        partialUpdatedSurveyToDo.setId(surveyToDo.getId());

        partialUpdatedSurveyToDo.status(UPDATED_STATUS).link(UPDATED_LINK).locatorId(UPDATED_LOCATOR_ID).comment(UPDATED_COMMENT);
        partialUpdatedSurveyToDo.setSurvey(survey);

        restSurveyToDoMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedSurveyToDo.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedSurveyToDo))
            )
            .andExpect(status().isOk());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
        SurveyToDo testSurveyToDo = surveyToDoList.get(surveyToDoList.size() - 1);
        assertThat(testSurveyToDo.getStatus()).isEqualTo(UPDATED_STATUS);
        assertThat(testSurveyToDo.getLocatorId()).isEqualTo(UPDATED_LOCATOR_ID);
        assertThat(testSurveyToDo.getComment()).isEqualTo(UPDATED_COMMENT);
    }

    @Test
    @Transactional
    void patchNonExistingSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, surveyToDo.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(surveyToDo))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(surveyToDo))
            )
            .andExpect(status().isBadRequest());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamSurveyToDo() throws Exception {
        int databaseSizeBeforeUpdate = surveyToDoRepository.findAll().size();
        surveyToDo.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restSurveyToDoMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(surveyToDo))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the SurveyToDo in the database
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteSurveyToDo() throws Exception {
        // Initialize the database
        surveyToDoRepository.saveAndFlush(surveyToDo);

        int databaseSizeBeforeDelete = surveyToDoRepository.findAll().size();

        // Delete the surveyToDo
        restSurveyToDoMockMvc
            .perform(delete(ENTITY_API_URL_ID, surveyToDo.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<SurveyToDo> surveyToDoList = surveyToDoRepository.findAll();
        assertThat(surveyToDoList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
