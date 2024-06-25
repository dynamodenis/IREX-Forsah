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
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyVersion;
import org.irex.forsah.domain.Question;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.QuestionRepository;
import org.irex.forsah.repository.ReplyRepository;
import org.irex.forsah.repository.SurveyRepository;
import org.irex.forsah.repository.SurveyVersionRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.util.Map;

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

    private static final Integer DEFAULT_LOCATOR_ID = 1;
    private static final Integer UPDATED_LOCATOR_ID = 2;

    private static final Long DEFAULT_KOBO_ID_RESPONSE = (long) 1;
    private static final Long UPDATED_KOBO_ID_RESPONSE = (long) 2;

    private static final String ENTITY_API_URL = "/api/replies";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private ReplyRepository replyRepository;

    @Autowired
    private InstitutionRepository institutionRepository;

    @Autowired
    private SurveyRepository surveyRepository;

    @Autowired
    private SurveyVersionRepository surveyVersionRepository;

    @Autowired
    private QuestionRepository questionRepository;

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
        Reply reply = new Reply()
            .date(DEFAULT_DATE)
            .reviewDate(DEFAULT_REVIEW_DATE)
            .reviewComment(DEFAULT_REVIEW_COMMENT)
            .locatorId(DEFAULT_LOCATOR_ID)
            .koboIdResponse(DEFAULT_KOBO_ID_RESPONSE);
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
        Reply reply = new Reply()
            .date(UPDATED_DATE)
            .reviewDate(UPDATED_REVIEW_DATE)
            .reviewComment(UPDATED_REVIEW_COMMENT)
            .locatorId(UPDATED_LOCATOR_ID)
            .koboIdResponse(UPDATED_KOBO_ID_RESPONSE);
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
        assertThat(testReply.getLocatorId()).isEqualTo(DEFAULT_LOCATOR_ID);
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
            .andExpect(jsonPath("$.[*].reviewComment").value(hasItem(DEFAULT_REVIEW_COMMENT)))
            .andExpect(jsonPath("$.[*].locatorId").value(hasItem(DEFAULT_LOCATOR_ID)));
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
            .andExpect(jsonPath("$.reviewComment").value(DEFAULT_REVIEW_COMMENT))
            .andExpect(jsonPath("$.locatorId").value(DEFAULT_LOCATOR_ID));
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
        updatedReply.date(UPDATED_DATE).reviewDate(UPDATED_REVIEW_DATE).reviewComment(UPDATED_REVIEW_COMMENT).locatorId(UPDATED_LOCATOR_ID);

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
        assertThat(testReply.getLocatorId()).isEqualTo(UPDATED_LOCATOR_ID);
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

        partialUpdatedReply.reviewDate(UPDATED_REVIEW_DATE).reviewComment(UPDATED_REVIEW_COMMENT);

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
        assertThat(testReply.getReviewDate()).isEqualTo(UPDATED_REVIEW_DATE);
        assertThat(testReply.getReviewComment()).isEqualTo(UPDATED_REVIEW_COMMENT);
        assertThat(testReply.getLocatorId()).isEqualTo(DEFAULT_LOCATOR_ID);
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

        partialUpdatedReply
            .date(UPDATED_DATE)
            .reviewDate(UPDATED_REVIEW_DATE)
            .reviewComment(UPDATED_REVIEW_COMMENT)
            .locatorId(UPDATED_LOCATOR_ID);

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
        assertThat(testReply.getLocatorId()).isEqualTo(UPDATED_LOCATOR_ID);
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

    @Test
    @Transactional
    void testNewReplyFromKobo() throws Exception {
        String json = "{\"name\":\"John\", \"age\":30}";

        ObjectMapper mapper = new ObjectMapper();
        Map<String, Object> map = mapper.readValue(json, Map.class);

        restReplyMockMvc
            .perform(post("/api/replies/new-reply-from-kobo")
            .contentType(MediaType.APPLICATION_JSON)
            .content(TestUtil.convertObjectToJsonBytes(map)))
            .andExpect(status().isBadRequest());
        

        // The next text is ommited because the method, if the survey is not found, the process search the form in Kobo.

        // region - Surevey's 'Variables
        String formID = "aL3FKEVFyn7GFWivjXftNg";
        String formVersion = "vHppZPS86TMqtTw7wMUZSd";
        String questionPath_1 = "group_ey5/first_q";
        String questionPath_2 = "group_ey5/group_cs0/Q1";
        String questionPath_3 = "group_ey5/group_cs0/Q2";
        String calculated_1 = "C13";
        String calculated_2 = "C17";
        String calculated_3 = "T1";
        // endregion

        // region - Creation of survey and its questions to check the saving of the reply
        Institution institution = new Institution();
        institution.setName("Institution 1");
        institutionRepository.saveAndFlush(institution);

        Survey survey = new Survey();
        survey.setIdCode(formID);
        //survey.setInstitution(institution);
        surveyRepository.saveAndFlush(survey);

        SurveyVersion version = new SurveyVersion();
        version.setSurvey(survey);
        version.setVersion(formVersion);
        surveyVersionRepository.saveAndFlush(version);

        Question question_1 = new Question();
        question_1.setQuestion("First new question");
        question_1.setKoboXPath(questionPath_1);
        question_1.setKoboName(questionPath_1);
        question_1.setSurvey(survey);
        questionRepository.saveAndFlush(question_1);

        Question question_2 = new Question();
        question_2.setQuestion("Second new question");
        question_2.setKoboXPath(questionPath_2);
        question_2.setKoboName(questionPath_2);
        question_2.setSurvey(survey);
        questionRepository.saveAndFlush(question_2);

        Question question_3 = new Question();
        question_3.setQuestion("Third new question");
        question_3.setKoboXPath(questionPath_3);
        question_3.setKoboName(questionPath_3);
        question_3.setSurvey(survey);
        questionRepository.saveAndFlush(question_3);

        Question calculatedQuestion_1 = new Question();
        calculatedQuestion_1.setQuestion("");
        calculatedQuestion_1.setKoboXPath(calculated_1);
        calculatedQuestion_1.setKoboName(calculated_1);
        calculatedQuestion_1.setSurvey(survey);
        questionRepository.saveAndFlush(calculatedQuestion_1);

        Question calculatedQuestion_2 = new Question();
        calculatedQuestion_2.setQuestion("");
        calculatedQuestion_2.setKoboXPath(calculated_2);
        calculatedQuestion_2.setKoboName(calculated_2);
        calculatedQuestion_2.setSurvey(survey);
        questionRepository.saveAndFlush(calculatedQuestion_2);

        Question calculatedQuestion_3 = new Question();
        calculatedQuestion_3.setQuestion("");
        calculatedQuestion_3.setKoboXPath(calculated_3);
        calculatedQuestion_3.setKoboName(calculated_3);
        calculatedQuestion_3.setSurvey(survey);
        questionRepository.saveAndFlush(calculatedQuestion_3);
        // endregion

        // region - Json from Kobo
        json = "{ "+
                        "    \"_id\": 7, " +
                        "    \"formhub/uuid\": \"" + formID + "\", " +
                        "    \"start\": \"2024-01-31T10:28:27.749-03:00\", " +
                        "    \"end\": \"2024-01-31T10:30:04.666-03:00\", " +
                        "    \"username\": \"username not found\", " +
                        "    \"" + questionPath_1 + "\": \"Reply to the first new question\", "+
                        "    \"" + questionPath_2 + "\": \"Response 2\", " +
                        "    \"" + questionPath_3 + "\": \"Response 3\", " +
                        "    \"" + calculated_1 + "\": \"4\", " +
                        "    \"" + calculated_2 + "\": \"5\", " +
                        "    \"" + calculated_3 + "\": \"15\", " +
                        "    \"__version__\": \" " + formVersion + " \", " +
                        "    \"meta/instanceID\": \"uuid:5ab2db03-6100-436e-83a5-7f6c221ce642\", " +
                        "    \"_xform_id_string\": \"" + formID + "\", " +
                        "    \"_uuid\": \"5ab2db03-6100-436e-83a5-7f6c221ce642\", " +
                        "    \"_attachments\": [ " +
                        "      { " +
                        "        \"download_url\": \"https://kc.forsah-stg.dgstg.org/media/original?media_file=super_admin%2Fattachments%2Fdc6eb8b407b94cff925175ddb5e83321%2F20584e33-3590-457f-ad10-9b8fe0096882%2FPPxYL820bf-16_22_28.jpg\", " +
                        "        \"download_large_url\": \"https://kc.forsah-stg.dgstg.org/media/large?media_file=super_admin%2Fattachments%2Fdc6eb8b407b94cff925175ddb5e83321%2F20584e33-3590-457f-ad10-9b8fe0096882%2FPPxYL820bf-16_22_28.jpg\", " +
                        "        \"download_medium_url\": \"https://kc.forsah-stg.dgstg.org/media/medium?media_file=super_admin%2Fattachments%2Fdc6eb8b407b94cff925175ddb5e83321%2F20584e33-3590-457f-ad10-9b8fe0096882%2FPPxYL820bf-16_22_28.jpg\", " +
                        "        \"download_small_url\": \"https://kc.forsah-stg.dgstg.org/media/small?media_file=super_admin%2Fattachments%2Fdc6eb8b407b94cff925175ddb5e83321%2F20584e33-3590-457f-ad10-9b8fe0096882%2FPPxYL820bf-16_22_28.jpg\", " +
                        "        \"mimetype\": \"image/jpeg\", " +
                        "        \"filename\": \"super_admin/attachments/dc6eb8b407b94cff925175ddb5e83321/20584e33-3590-457f-ad10-9b8fe0096882/PPxYL820bf-16_22_28.jpg\", " +
                        "        \"instance\": 4, " +
                        "        \"xform\": 2, " +
                        "        \"id\": 3 " +
                        "      } " +
                        "    ], " +
                        "    \"_status\": \"submitted_via_web\", " +
                        "    \"_geolocation\": [ " +
                        "      null, " +
                        "      null " +
                        "    ], " +
                        "    \"_submission_time\": \"2024-01-31T13:30:04\", " +
                        "    \"_tags\": [ " +
                        "    ], " +
                        "    \"_notes\": [ " +
                        "    ], "+
                        "    \"_validation_status\": { " +
                        "    }, " +
                        "    \"_submitted_by\": null " +
                        "  }";
        // endregion

        // map = mapper.readValue(json, Map.class);

        
        // restReplyMockMvc
        //     .perform(post("/api/replies/new-reply-from-kobo")
        //     .contentType(MediaType.APPLICATION_JSON)
        //     .content(TestUtil.convertObjectToJsonBytes(map)))
        //     .andExpect(status().isOk());
    }
}
