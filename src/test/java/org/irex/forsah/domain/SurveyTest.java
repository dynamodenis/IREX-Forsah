package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.InstitutionTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;

import java.util.HashSet;
import java.util.Set;
import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class SurveyTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Survey.class);
        Survey survey1 = getSurveySample1();
        Survey survey2 = new Survey();
        assertThat(survey1).isNotEqualTo(survey2);

        survey2.setId(survey1.getId());
        assertThat(survey1).isEqualTo(survey2);

        survey2 = getSurveySample2();
        assertThat(survey1).isNotEqualTo(survey2);
    }

    @Test
    void institutionTest() throws Exception {
        Survey survey = getSurveyRandomSampleGenerator();
        Institution institutionBack = getInstitutionRandomSampleGenerator();

        survey.addInstitution(institutionBack);
        assertThat(survey.getInstitutions()).containsOnly(institutionBack);

        survey.removeInstitution(institutionBack);
        assertThat(survey.getInstitutions()).doesNotContain(institutionBack);

        survey.institutions(new HashSet<>(Set.of(institutionBack)));
        assertThat(survey.getInstitutions()).containsOnly(institutionBack);

        survey.setInstitutions(new HashSet<>());
        assertThat(survey.getInstitutions()).doesNotContain(institutionBack);
    }
}
