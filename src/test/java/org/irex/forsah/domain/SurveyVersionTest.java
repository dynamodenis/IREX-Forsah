package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.SurveyTestSamples.*;
import static org.irex.forsah.domain.SurveyVersionTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class SurveyVersionTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(SurveyVersion.class);
        SurveyVersion surveyVersion1 = getSurveyVersionSample1();
        SurveyVersion surveyVersion2 = new SurveyVersion();
        assertThat(surveyVersion1).isNotEqualTo(surveyVersion2);

        surveyVersion2.setId(surveyVersion1.getId());
        assertThat(surveyVersion1).isEqualTo(surveyVersion2);

        surveyVersion2 = getSurveyVersionSample2();
        assertThat(surveyVersion1).isNotEqualTo(surveyVersion2);
    }

    @Test
    void surveyTest() throws Exception {
        SurveyVersion surveyVersion = getSurveyVersionRandomSampleGenerator();
        Survey surveyBack = getSurveyRandomSampleGenerator();

        surveyVersion.setSurvey(surveyBack);
        assertThat(surveyVersion.getSurvey()).isEqualTo(surveyBack);

        surveyVersion.survey(null);
        assertThat(surveyVersion.getSurvey()).isNull();
    }
}
