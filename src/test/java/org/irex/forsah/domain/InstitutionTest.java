package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.AccreditationBodyTestSamples.*;
import static org.irex.forsah.domain.AvailableFacilitieTestSamples.*;
import static org.irex.forsah.domain.GovernorateTestSamples.*;
import static org.irex.forsah.domain.InstitutionTestSamples.*;
import static org.irex.forsah.domain.ProgramLevelTestSamples.*;
import static org.irex.forsah.domain.RegionTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;
import static org.irex.forsah.domain.TrainingProgramEconomicSectorTestSamples.*;

import java.util.HashSet;
import java.util.Set;
import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class InstitutionTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Institution.class);
        Institution institution1 = getInstitutionSample1();
        Institution institution2 = new Institution();
        assertThat(institution1).isNotEqualTo(institution2);

        institution2.setId(institution1.getId());
        assertThat(institution1).isEqualTo(institution2);

        institution2 = getInstitutionSample2();
        assertThat(institution1).isNotEqualTo(institution2);
    }

    @Test
    void regionTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        Region regionBack = getRegionRandomSampleGenerator();

        institution.setRegion(regionBack);
        assertThat(institution.getRegion()).isEqualTo(regionBack);

        institution.region(null);
        assertThat(institution.getRegion()).isNull();
    }

    @Test
    void governorateTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        Governorate governorateBack = getGovernorateRandomSampleGenerator();

        institution.setGovernorate(governorateBack);
        assertThat(institution.getGovernorate()).isEqualTo(governorateBack);

        institution.governorate(null);
        assertThat(institution.getGovernorate()).isNull();
    }

    @Test
    void accreditationBodyTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        AccreditationBody accreditationBodyBack = getAccreditationBodyRandomSampleGenerator();

        institution.setAccreditationBody(accreditationBodyBack);
        assertThat(institution.getAccreditationBody()).isEqualTo(accreditationBodyBack);

        institution.accreditationBody(null);
        assertThat(institution.getAccreditationBody()).isNull();
    }

    @Test
    void programLevelTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        ProgramLevel programLevelBack = getProgramLevelRandomSampleGenerator();

        institution.setProgramLevel(programLevelBack);
        assertThat(institution.getProgramLevel()).isEqualTo(programLevelBack);

        institution.programLevel(null);
        assertThat(institution.getProgramLevel()).isNull();
    }

    @Test
    void availableFacilitieTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        AvailableFacilitie availableFacilitieBack = getAvailableFacilitieRandomSampleGenerator();

        institution.addAvailableFacilitie(availableFacilitieBack);
        assertThat(institution.getAvailableFacilities()).containsOnly(availableFacilitieBack);

        institution.removeAvailableFacilitie(availableFacilitieBack);
        assertThat(institution.getAvailableFacilities()).doesNotContain(availableFacilitieBack);

        institution.availableFacilities(new HashSet<>(Set.of(availableFacilitieBack)));
        assertThat(institution.getAvailableFacilities()).containsOnly(availableFacilitieBack);

        institution.setAvailableFacilities(new HashSet<>());
        assertThat(institution.getAvailableFacilities()).doesNotContain(availableFacilitieBack);
    }

    @Test
    void trainingProgramEconomicSectorTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        TrainingProgramEconomicSector trainingProgramEconomicSectorBack = getTrainingProgramEconomicSectorRandomSampleGenerator();

        institution.addTrainingProgramEconomicSector(trainingProgramEconomicSectorBack);
        assertThat(institution.getTrainingProgramEconomicSectors()).containsOnly(trainingProgramEconomicSectorBack);

        institution.removeTrainingProgramEconomicSector(trainingProgramEconomicSectorBack);
        assertThat(institution.getTrainingProgramEconomicSectors()).doesNotContain(trainingProgramEconomicSectorBack);

        institution.trainingProgramEconomicSectors(new HashSet<>(Set.of(trainingProgramEconomicSectorBack)));
        assertThat(institution.getTrainingProgramEconomicSectors()).containsOnly(trainingProgramEconomicSectorBack);

        institution.setTrainingProgramEconomicSectors(new HashSet<>());
        assertThat(institution.getTrainingProgramEconomicSectors()).doesNotContain(trainingProgramEconomicSectorBack);
    }

    @Test
    void surveyTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        Survey surveyBack = getSurveyRandomSampleGenerator();

        institution.addSurvey(surveyBack);
        assertThat(institution.getSurveys()).containsOnly(surveyBack);
        assertThat(surveyBack.getInstitutions()).containsOnly(institution);

        institution.removeSurvey(surveyBack);
        assertThat(institution.getSurveys()).doesNotContain(surveyBack);
        assertThat(surveyBack.getInstitutions()).doesNotContain(institution);

        institution.surveys(new HashSet<>(Set.of(surveyBack)));
        assertThat(institution.getSurveys()).containsOnly(surveyBack);
        assertThat(surveyBack.getInstitutions()).containsOnly(institution);

        institution.setSurveys(new HashSet<>());
        assertThat(institution.getSurveys()).doesNotContain(surveyBack);
        assertThat(surveyBack.getInstitutions()).doesNotContain(institution);
    }
}
