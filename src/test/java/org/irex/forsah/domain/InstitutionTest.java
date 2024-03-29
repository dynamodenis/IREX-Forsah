package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.InstitutionTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;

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
