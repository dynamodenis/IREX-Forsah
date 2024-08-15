package org.irex.forsah.web.rest;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.hasItem;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import jakarta.persistence.EntityManager;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;
import org.irex.forsah.IntegrationTest;
import org.irex.forsah.domain.Governorate;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Region;
import org.irex.forsah.repository.GovernorateRepository;
import org.irex.forsah.repository.InstitutionRepository;
import org.irex.forsah.repository.RegionRepository;
import org.irex.forsah.security.AuthoritiesConstants;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockMvcRequestBuilders;
import org.springframework.transaction.annotation.Transactional;

/**
 * Integration tests for the {@link InstitutionResource} REST controller.
 */
@IntegrationTest
@ExtendWith(MockitoExtension.class)
@AutoConfigureMockMvc
@WithMockUser(authorities = AuthoritiesConstants.ADMIN)
class InstitutionResourceIT {

    private static final String DEFAULT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_ACRONYM = "AAAAAAAAAA";
    private static final String UPDATED_ACRONYM = "BBBBBBBBBB";

    private static final String DEFAULT_COMMENT = "AAAAAAAAAA";
    private static final String UPDATED_COMMENT = "BBBBBBBBBB";

    private static final String DEFAULT_LOGO = "AAAAAAAAAA";
    private static final String UPDATED_LOGO = "BBBBBBBBBB";

    private static final String DEFAULT_ADDRESS = "AAAAAAAAAA";
    private static final String UPDATED_ADDRESS = "BBBBBBBBBB";

    private static final String DEFAULT_OTHER_LOCATIONS = "AAAAAAAAAA";
    private static final String UPDATED_OTHER_LOCATIONS = "BBBBBBBBBB";

    private static final String DEFAULT_FOCAL_POINT_NAME = "AAAAAAAAAA";
    private static final String UPDATED_FOCAL_POINT_NAME = "BBBBBBBBBB";

    private static final String DEFAULT_EMAIL = "AAAAAAAAAA";
    private static final String UPDATED_EMAIL = "BBBBBBBBBB";

    private static final String DEFAULT_MOBILE_PHONE = "AAAAAAAAAA";
    private static final String UPDATED_MOBILE_PHONE = "BBBBBBBBBB";

    private static final String DEFAULT_TELEPHONE = "AAAAAAAAA";
    private static final String UPDATED_TELEPHONE = "BBBBBBBBB";

    private static final Integer DEFAULT_YEAR_ESTABLISHMENT = 1900;
    private static final Integer UPDATED_YEAR_ESTABLISHMENT = 1901;

    private static final Double DEFAULT_TOTAL_SURFACE_AREA = 1D;
    private static final Double UPDATED_TOTAL_SURFACE_AREA = 2D;

    private static final Integer DEFAULT_NUMBER_PROGRAMS = 1;
    private static final Integer UPDATED_NUMBER_PROGRAMS = 2;

    private static final Integer DEFAULT_NUMBER_FULL_TIME_STUDENTS = 1;
    private static final Integer UPDATED_NUMBER_FULL_TIME_STUDENTS = 2;

    private static final Integer DEFAULT_NUMBER_PART_TIME_STUDENTS = 1;
    private static final Integer UPDATED_NUMBER_PART_TIME_STUDENTS = 2;

    private static final String DEFAULT_AGE_GROUPS = "AAAAAAAAAA";
    private static final String UPDATED_AGE_GROUPS = "BBBBBBBBBB";

    private static final String ENTITY_API_URL = "/api/institutions";
    private static final String ENTITY_API_URL_ID = ENTITY_API_URL + "/{id}";

    private static Random random = new Random();
    private static AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    @Autowired
    private InstitutionRepository institutionRepository;

    @Autowired
    private RegionRepository regionRepository;

    @Autowired
    private GovernorateRepository governorateRepository;

    @Mock
    private InstitutionRepository institutionRepositoryMock;

    @Autowired
    private EntityManager em;

    @Autowired
    private MockMvc restInstitutionMockMvc;

    private Institution institution;

    /**
     * Create an entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Institution createEntity(EntityManager em) {
        Region region = new Region().name("Region");

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);

        Institution institution = new Institution()
            .governorate(governorate)
            .name(DEFAULT_NAME)
            .acronym(DEFAULT_ACRONYM)
            .comment(DEFAULT_COMMENT)
            //.logo(DEFAULT_LOGO)
            .address(DEFAULT_ADDRESS)
            .otherLocations(DEFAULT_OTHER_LOCATIONS)
            .focalPointName(DEFAULT_FOCAL_POINT_NAME)
            .email(DEFAULT_EMAIL)
            .mobilePhone(DEFAULT_MOBILE_PHONE)
            .telephone(DEFAULT_TELEPHONE)
            .yearEstablishment(DEFAULT_YEAR_ESTABLISHMENT)
            .totalSurfaceArea(DEFAULT_TOTAL_SURFACE_AREA)
            .numberPrograms(DEFAULT_NUMBER_PROGRAMS)
            .numberFullTimeStudents(DEFAULT_NUMBER_FULL_TIME_STUDENTS)
            .numberPartTimeStudents(DEFAULT_NUMBER_PART_TIME_STUDENTS)
            .ageGroups(DEFAULT_AGE_GROUPS);
        return institution;
    }

    /**
     * Create an updated entity for this test.
     *
     * This is a static method, as tests for other entities might also need it,
     * if they test an entity which requires the current entity.
     */
    public static Institution createUpdatedEntity(EntityManager em) {
        Region region = new Region().name("Region");

        Governorate governorate = new Governorate()
        .name("Governorate")
        .region(region);

        Institution institution = new Institution()
            .governorate(governorate)
            .name(UPDATED_NAME)
            .comment(UPDATED_COMMENT)
            //.logo(UPDATED_LOGO)
            .address(UPDATED_ADDRESS)
            .otherLocations(UPDATED_OTHER_LOCATIONS)
            .focalPointName(UPDATED_FOCAL_POINT_NAME)
            .email(UPDATED_EMAIL)
            .mobilePhone(UPDATED_MOBILE_PHONE)
            .telephone(UPDATED_TELEPHONE)
            .yearEstablishment(UPDATED_YEAR_ESTABLISHMENT)
            .totalSurfaceArea(UPDATED_TOTAL_SURFACE_AREA)
            .numberPrograms(UPDATED_NUMBER_PROGRAMS)
            .numberFullTimeStudents(UPDATED_NUMBER_FULL_TIME_STUDENTS)
            .numberPartTimeStudents(UPDATED_NUMBER_PART_TIME_STUDENTS)
            .ageGroups(UPDATED_AGE_GROUPS);
        return institution;
    }

    @BeforeEach
    public void initTest() {
        institution = createEntity(em);
    }

    @Test
    @Transactional
    void createInstitution() throws Exception {
        int databaseSizeBeforeCreate = institutionRepository.findAll().size();
        // Create the Institution

        MockMultipartFile institutionJson = new MockMultipartFile(
            "institution",
            "",
            "application/json",
            TestUtil.convertObjectToJsonBytes(institution)
        );

        MockMultipartFile logoFile = new MockMultipartFile(
            "logo",
            "logo.png",
            MediaType.IMAGE_PNG_VALUE,
            "test image content".getBytes()
        );

        // next code perform POST request by defoult
        restInstitutionMockMvc.perform(MockMvcRequestBuilders.multipart(ENTITY_API_URL)
            .file(institutionJson)
            .file(logoFile)
            .contentType(MediaType.MULTIPART_FORM_DATA))
        .andExpect(status().isCreated());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeCreate + 1);
        Institution testInstitution = institutionList.get(institutionList.size() - 1);
        assertThat(testInstitution.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testInstitution.getComment()).isEqualTo(DEFAULT_COMMENT);
        assertThat(testInstitution.getAddress()).isEqualTo(DEFAULT_ADDRESS);
        assertThat(testInstitution.getOtherLocations()).isEqualTo(DEFAULT_OTHER_LOCATIONS);
        assertThat(testInstitution.getFocalPointName()).isEqualTo(DEFAULT_FOCAL_POINT_NAME);
        assertThat(testInstitution.getEmail()).isEqualTo(DEFAULT_EMAIL);
        assertThat(testInstitution.getMobilePhone()).isEqualTo(DEFAULT_MOBILE_PHONE);
        assertThat(testInstitution.getTelephone()).isEqualTo(DEFAULT_TELEPHONE);
        assertThat(testInstitution.getYearEstablishment()).isEqualTo(DEFAULT_YEAR_ESTABLISHMENT);
        assertThat(testInstitution.getTotalSurfaceArea()).isEqualTo(DEFAULT_TOTAL_SURFACE_AREA);
        assertThat(testInstitution.getNumberPrograms()).isEqualTo(DEFAULT_NUMBER_PROGRAMS);
        assertThat(testInstitution.getNumberFullTimeStudents()).isEqualTo(DEFAULT_NUMBER_FULL_TIME_STUDENTS);
        assertThat(testInstitution.getNumberPartTimeStudents()).isEqualTo(DEFAULT_NUMBER_PART_TIME_STUDENTS);
        assertThat(testInstitution.getAgeGroups()).isEqualTo(DEFAULT_AGE_GROUPS);
    }

    @Test
    @Transactional
    void createInstitutionWithExistingId() throws Exception {
        // Create the Institution with an existing ID
        institution.setId(1L);

        int databaseSizeBeforeCreate = institutionRepository.findAll().size();

        // An entity with an existing ID cannot be created, so this API call must fail
        restInstitutionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(institution)))
            .andExpect(status().isBadRequest());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeCreate);
    }

    @Test
    @Transactional
    void checkNameIsRequired() throws Exception {
        int databaseSizeBeforeTest = institutionRepository.findAll().size();
        // set the field null
        institution.setName(null);

        // Create the Institution, which fails.

        restInstitutionMockMvc
            .perform(post(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(institution)))
            .andExpect(status().isBadRequest());

        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeTest);
    }

    @Test
    @Transactional
    void getAllInstitutions() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        // Get all the institutionList
        restInstitutionMockMvc
            .perform(get(ENTITY_API_URL + "?sort=id,desc"))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.[*].id").value(hasItem(institution.getId().intValue())))
            .andExpect(jsonPath("$.[*].name").value(hasItem(DEFAULT_NAME)))
            .andExpect(jsonPath("$.[*].comment").value(hasItem(DEFAULT_COMMENT)))
            .andExpect(jsonPath("$.[*].address").value(hasItem(DEFAULT_ADDRESS)))
            .andExpect(jsonPath("$.[*].otherLocations").value(hasItem(DEFAULT_OTHER_LOCATIONS)))
            .andExpect(jsonPath("$.[*].focalPointName").value(hasItem(DEFAULT_FOCAL_POINT_NAME)))
            .andExpect(jsonPath("$.[*].email").value(hasItem(DEFAULT_EMAIL)))
            .andExpect(jsonPath("$.[*].mobilePhone").value(hasItem(DEFAULT_MOBILE_PHONE)))
            .andExpect(jsonPath("$.[*].telephone").value(hasItem(DEFAULT_TELEPHONE)))
            .andExpect(jsonPath("$.[*].yearEstablishment").value(hasItem(DEFAULT_YEAR_ESTABLISHMENT)))
            .andExpect(jsonPath("$.[*].totalSurfaceArea").value(hasItem(DEFAULT_TOTAL_SURFACE_AREA.doubleValue())))
            .andExpect(jsonPath("$.[*].numberPrograms").value(hasItem(DEFAULT_NUMBER_PROGRAMS)))
            .andExpect(jsonPath("$.[*].numberFullTimeStudents").value(hasItem(DEFAULT_NUMBER_FULL_TIME_STUDENTS)))
            .andExpect(jsonPath("$.[*].numberPartTimeStudents").value(hasItem(DEFAULT_NUMBER_PART_TIME_STUDENTS)))
            .andExpect(jsonPath("$.[*].ageGroups").value(hasItem(DEFAULT_AGE_GROUPS)));
    }

    @SuppressWarnings({ "unchecked" })
    void getAllInstitutionsWithEagerRelationshipsIsEnabled() throws Exception {
        when(institutionRepositoryMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restInstitutionMockMvc.perform(get(ENTITY_API_URL + "?eagerload=true")).andExpect(status().isOk());

        verify(institutionRepositoryMock, times(1)).findAllWithEagerRelationships(any());
    }

    @SuppressWarnings({ "unchecked" })
    void getAllInstitutionsWithEagerRelationshipsIsNotEnabled() throws Exception {
        when(institutionRepositoryMock.findAllWithEagerRelationships(any())).thenReturn(new PageImpl(new ArrayList<>()));

        restInstitutionMockMvc.perform(get(ENTITY_API_URL + "?eagerload=false")).andExpect(status().isOk());
        verify(institutionRepositoryMock, times(1)).findAll(any(Pageable.class));
    }

    @Test
    @Transactional
    void getInstitution() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        // Get the institution
        restInstitutionMockMvc
            .perform(get(ENTITY_API_URL_ID, institution.getId()))
            .andExpect(status().isOk())
            .andExpect(content().contentType(MediaType.APPLICATION_JSON_VALUE))
            .andExpect(jsonPath("$.id").value(institution.getId().intValue()))
            .andExpect(jsonPath("$.name").value(DEFAULT_NAME))
            .andExpect(jsonPath("$.comment").value(DEFAULT_COMMENT))
            .andExpect(jsonPath("$.address").value(DEFAULT_ADDRESS))
            .andExpect(jsonPath("$.otherLocations").value(DEFAULT_OTHER_LOCATIONS))
            .andExpect(jsonPath("$.focalPointName").value(DEFAULT_FOCAL_POINT_NAME))
            .andExpect(jsonPath("$.email").value(DEFAULT_EMAIL))
            .andExpect(jsonPath("$.mobilePhone").value(DEFAULT_MOBILE_PHONE))
            .andExpect(jsonPath("$.telephone").value(DEFAULT_TELEPHONE))
            .andExpect(jsonPath("$.yearEstablishment").value(DEFAULT_YEAR_ESTABLISHMENT))
            .andExpect(jsonPath("$.totalSurfaceArea").value(DEFAULT_TOTAL_SURFACE_AREA.doubleValue()))
            .andExpect(jsonPath("$.numberPrograms").value(DEFAULT_NUMBER_PROGRAMS))
            .andExpect(jsonPath("$.numberFullTimeStudents").value(DEFAULT_NUMBER_FULL_TIME_STUDENTS))
            .andExpect(jsonPath("$.numberPartTimeStudents").value(DEFAULT_NUMBER_PART_TIME_STUDENTS))
            .andExpect(jsonPath("$.ageGroups").value(DEFAULT_AGE_GROUPS));
    }

    @Test
    @Transactional
    void getNonExistingInstitution() throws Exception {
        // Get the institution
        restInstitutionMockMvc.perform(get(ENTITY_API_URL_ID, Long.MAX_VALUE)).andExpect(status().isNotFound());
    }

    @Test
    @Transactional
    void putExistingInstitution() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();

        // Update the institution
        Institution updatedInstitution = institutionRepository.findById(institution.getId()).orElseThrow();
        // Disconnect from session so that the updates on updatedInstitution are not directly saved in db
        em.detach(updatedInstitution);
        updatedInstitution
            .name(UPDATED_NAME)
            .comment(UPDATED_COMMENT)
            .address(UPDATED_ADDRESS)
            .otherLocations(UPDATED_OTHER_LOCATIONS)
            .focalPointName(UPDATED_FOCAL_POINT_NAME)
            .email(UPDATED_EMAIL)
            .mobilePhone(UPDATED_MOBILE_PHONE)
            .telephone(UPDATED_TELEPHONE)
            .yearEstablishment(UPDATED_YEAR_ESTABLISHMENT)
            .totalSurfaceArea(UPDATED_TOTAL_SURFACE_AREA)
            .numberPrograms(UPDATED_NUMBER_PROGRAMS)
            .numberFullTimeStudents(UPDATED_NUMBER_FULL_TIME_STUDENTS)
            .numberPartTimeStudents(UPDATED_NUMBER_PART_TIME_STUDENTS)
            .ageGroups(UPDATED_AGE_GROUPS);


            MockMultipartFile institutionJson = new MockMultipartFile(
                "institution",
                "",
                "application/json",
                TestUtil.convertObjectToJsonBytes(updatedInstitution)
            );

            // Create a MockMultipartFile for the logo
            MockMultipartFile logoFile = new MockMultipartFile(
                "logo",
                "logo.png",
                MediaType.IMAGE_PNG_VALUE,
                "test image content".getBytes()
            );

            // Perform the PUT request with multipart/form-data
            restInstitutionMockMvc.perform(MockMvcRequestBuilders.multipart(ENTITY_API_URL_ID, updatedInstitution.getId())
                    .file(institutionJson)
                    .file(logoFile)
                    .with(request -> {
                        request.setMethod("PUT");
                        return request;
                    })
                    .contentType(MediaType.MULTIPART_FORM_DATA))
                .andExpect(status().isOk());
                
        // restInstitutionMockMvc
        //     .perform(
        //         put(ENTITY_API_URL_ID, updatedInstitution.getId())
        //             .contentType(MediaType.APPLICATION_JSON)
        //             .content(TestUtil.convertObjectToJsonBytes(updatedInstitution))
        //     )
        //     .andExpect(status().isOk());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
        Institution testInstitution = institutionList.get(institutionList.size() - 1);
        assertThat(testInstitution.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testInstitution.getComment()).isEqualTo(UPDATED_COMMENT);
        assertThat(testInstitution.getAddress()).isEqualTo(UPDATED_ADDRESS);
        assertThat(testInstitution.getOtherLocations()).isEqualTo(UPDATED_OTHER_LOCATIONS);
        assertThat(testInstitution.getFocalPointName()).isEqualTo(UPDATED_FOCAL_POINT_NAME);
        assertThat(testInstitution.getEmail()).isEqualTo(UPDATED_EMAIL);
        assertThat(testInstitution.getMobilePhone()).isEqualTo(UPDATED_MOBILE_PHONE);
        assertThat(testInstitution.getTelephone()).isEqualTo(UPDATED_TELEPHONE);
        assertThat(testInstitution.getYearEstablishment()).isEqualTo(UPDATED_YEAR_ESTABLISHMENT);
        assertThat(testInstitution.getTotalSurfaceArea()).isEqualTo(UPDATED_TOTAL_SURFACE_AREA);
        assertThat(testInstitution.getNumberPrograms()).isEqualTo(UPDATED_NUMBER_PROGRAMS);
        assertThat(testInstitution.getNumberFullTimeStudents()).isEqualTo(UPDATED_NUMBER_FULL_TIME_STUDENTS);
        assertThat(testInstitution.getNumberPartTimeStudents()).isEqualTo(UPDATED_NUMBER_PART_TIME_STUDENTS);
        assertThat(testInstitution.getAgeGroups()).isEqualTo(UPDATED_AGE_GROUPS);
    }

    @Test
    @Transactional
    void putNonExistingInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, institution.getId())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(institution))
            )
            .andExpect(status().isBadRequest());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithIdMismatchInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(
                put(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType(MediaType.APPLICATION_JSON)
                    .content(TestUtil.convertObjectToJsonBytes(institution))
            )
            .andExpect(status().isBadRequest());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void putWithMissingIdPathParamInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(put(ENTITY_API_URL).contentType(MediaType.APPLICATION_JSON).content(TestUtil.convertObjectToJsonBytes(institution)))
            .andExpect(status().isMethodNotAllowed());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void partialUpdateInstitutionWithPatch() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();

        // Update the institution using partial update
        Institution partialUpdatedInstitution = new Institution();
        partialUpdatedInstitution.setId(institution.getId());

        partialUpdatedInstitution
            .address(UPDATED_ADDRESS)
            .otherLocations(UPDATED_OTHER_LOCATIONS)
            .focalPointName(UPDATED_FOCAL_POINT_NAME)
            .totalSurfaceArea(UPDATED_TOTAL_SURFACE_AREA)
            .numberFullTimeStudents(UPDATED_NUMBER_FULL_TIME_STUDENTS)
            .ageGroups(UPDATED_AGE_GROUPS);

        restInstitutionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedInstitution.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedInstitution))
            )
            .andExpect(status().isOk());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
        Institution testInstitution = institutionList.get(institutionList.size() - 1);
        assertThat(testInstitution.getName()).isEqualTo(DEFAULT_NAME);
        assertThat(testInstitution.getComment()).isEqualTo(DEFAULT_COMMENT);
        assertThat(testInstitution.getAddress()).isEqualTo(UPDATED_ADDRESS);
        assertThat(testInstitution.getOtherLocations()).isEqualTo(UPDATED_OTHER_LOCATIONS);
        assertThat(testInstitution.getFocalPointName()).isEqualTo(UPDATED_FOCAL_POINT_NAME);
        assertThat(testInstitution.getEmail()).isEqualTo(DEFAULT_EMAIL);
        assertThat(testInstitution.getMobilePhone()).isEqualTo(DEFAULT_MOBILE_PHONE);
        assertThat(testInstitution.getTelephone()).isEqualTo(DEFAULT_TELEPHONE);
        assertThat(testInstitution.getYearEstablishment()).isEqualTo(DEFAULT_YEAR_ESTABLISHMENT);
        assertThat(testInstitution.getTotalSurfaceArea()).isEqualTo(UPDATED_TOTAL_SURFACE_AREA);
        assertThat(testInstitution.getNumberPrograms()).isEqualTo(DEFAULT_NUMBER_PROGRAMS);
        assertThat(testInstitution.getNumberFullTimeStudents()).isEqualTo(UPDATED_NUMBER_FULL_TIME_STUDENTS);
        assertThat(testInstitution.getNumberPartTimeStudents()).isEqualTo(DEFAULT_NUMBER_PART_TIME_STUDENTS);
        assertThat(testInstitution.getAgeGroups()).isEqualTo(UPDATED_AGE_GROUPS);
    }

    @Test
    @Transactional
    void fullUpdateInstitutionWithPatch() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();

        // Update the institution using partial update
        Institution partialUpdatedInstitution = new Institution();
        partialUpdatedInstitution.setId(institution.getId());

        partialUpdatedInstitution
            .name(UPDATED_NAME)
            .comment(UPDATED_COMMENT)
            //.logo(UPDATED_LOGO)
            .address(UPDATED_ADDRESS)
            .otherLocations(UPDATED_OTHER_LOCATIONS)
            .focalPointName(UPDATED_FOCAL_POINT_NAME)
            .email(UPDATED_EMAIL)
            .mobilePhone(UPDATED_MOBILE_PHONE)
            .telephone(UPDATED_TELEPHONE)
            .yearEstablishment(UPDATED_YEAR_ESTABLISHMENT)
            .totalSurfaceArea(UPDATED_TOTAL_SURFACE_AREA)
            .numberPrograms(UPDATED_NUMBER_PROGRAMS)
            .numberFullTimeStudents(UPDATED_NUMBER_FULL_TIME_STUDENTS)
            .numberPartTimeStudents(UPDATED_NUMBER_PART_TIME_STUDENTS)
            .ageGroups(UPDATED_AGE_GROUPS);

        restInstitutionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, partialUpdatedInstitution.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(partialUpdatedInstitution))
            )
            .andExpect(status().isOk());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
        Institution testInstitution = institutionList.get(institutionList.size() - 1);
        assertThat(testInstitution.getName()).isEqualTo(UPDATED_NAME);
        assertThat(testInstitution.getComment()).isEqualTo(UPDATED_COMMENT);
        assertThat(testInstitution.getAddress()).isEqualTo(UPDATED_ADDRESS);
        assertThat(testInstitution.getOtherLocations()).isEqualTo(UPDATED_OTHER_LOCATIONS);
        assertThat(testInstitution.getFocalPointName()).isEqualTo(UPDATED_FOCAL_POINT_NAME);
        assertThat(testInstitution.getEmail()).isEqualTo(UPDATED_EMAIL);
        assertThat(testInstitution.getMobilePhone()).isEqualTo(UPDATED_MOBILE_PHONE);
        assertThat(testInstitution.getTelephone()).isEqualTo(UPDATED_TELEPHONE);
        assertThat(testInstitution.getYearEstablishment()).isEqualTo(UPDATED_YEAR_ESTABLISHMENT);
        assertThat(testInstitution.getTotalSurfaceArea()).isEqualTo(UPDATED_TOTAL_SURFACE_AREA);
        assertThat(testInstitution.getNumberPrograms()).isEqualTo(UPDATED_NUMBER_PROGRAMS);
        assertThat(testInstitution.getNumberFullTimeStudents()).isEqualTo(UPDATED_NUMBER_FULL_TIME_STUDENTS);
        assertThat(testInstitution.getNumberPartTimeStudents()).isEqualTo(UPDATED_NUMBER_PART_TIME_STUDENTS);
        assertThat(testInstitution.getAgeGroups()).isEqualTo(UPDATED_AGE_GROUPS);
    }

    @Test
    @Transactional
    void patchNonExistingInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If the entity doesn't have an ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, institution.getId())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(institution))
            )
            .andExpect(status().isBadRequest());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithIdMismatchInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(
                patch(ENTITY_API_URL_ID, longCount.incrementAndGet())
                    .contentType("application/merge-patch+json")
                    .content(TestUtil.convertObjectToJsonBytes(institution))
            )
            .andExpect(status().isBadRequest());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void patchWithMissingIdPathParamInstitution() throws Exception {
        int databaseSizeBeforeUpdate = institutionRepository.findAll().size();
        institution.setId(longCount.incrementAndGet());

        // If url ID doesn't match entity ID, it will throw BadRequestAlertException
        restInstitutionMockMvc
            .perform(
                patch(ENTITY_API_URL).contentType("application/merge-patch+json").content(TestUtil.convertObjectToJsonBytes(institution))
            )
            .andExpect(status().isMethodNotAllowed());

        // Validate the Institution in the database
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeUpdate);
    }

    @Test
    @Transactional
    void deleteInstitution() throws Exception {
        // Initialize the database
        Region region = new Region().name("Region");
        regionRepository.saveAndFlush(region);

        Governorate governorate = new Governorate()
            .name("Governorate")
            .region(region);
        governorateRepository.saveAndFlush(governorate);

        institution.setRegion(region);
        institution.setGovernorate(governorate);
        institutionRepository.saveAndFlush(institution);

        int databaseSizeBeforeDelete = institutionRepository.findAll().size();

        // Delete the institution
        restInstitutionMockMvc
            .perform(delete(ENTITY_API_URL_ID, institution.getId()).accept(MediaType.APPLICATION_JSON))
            .andExpect(status().isNoContent());

        // Validate the database contains one less item
        List<Institution> institutionList = institutionRepository.findAll();
        assertThat(institutionList).hasSize(databaseSizeBeforeDelete - 1);
    }
}
