package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.InstitutionTestSamples.*;
import static org.irex.forsah.domain.ReplyTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;
import static org.irex.forsah.domain.SurveyToDoTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class SurveyToDoTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(SurveyToDo.class);
        SurveyToDo surveyToDo1 = getSurveyToDoSample1();
        SurveyToDo surveyToDo2 = new SurveyToDo();
        assertThat(surveyToDo1).isNotEqualTo(surveyToDo2);

        surveyToDo2.setId(surveyToDo1.getId());
        assertThat(surveyToDo1).isEqualTo(surveyToDo2);

        surveyToDo2 = getSurveyToDoSample2();
        assertThat(surveyToDo1).isNotEqualTo(surveyToDo2);
    }

    @Test
    void surveyTest() throws Exception {
        SurveyToDo surveyToDo = getSurveyToDoRandomSampleGenerator();
        Survey surveyBack = getSurveyRandomSampleGenerator();

        surveyToDo.setSurvey(surveyBack);
        assertThat(surveyToDo.getSurvey()).isEqualTo(surveyBack);

        surveyToDo.survey(null);
        assertThat(surveyToDo.getSurvey()).isNull();
    }

    @Test
    void institutionTest() throws Exception {
        SurveyToDo surveyToDo = getSurveyToDoRandomSampleGenerator();
        Institution institutionBack = getInstitutionRandomSampleGenerator();

        surveyToDo.setInstitution(institutionBack);
        assertThat(surveyToDo.getInstitution()).isEqualTo(institutionBack);

        surveyToDo.institution(null);
        assertThat(surveyToDo.getInstitution()).isNull();
    }

    @Test
    void replyTest() throws Exception {
        SurveyToDo surveyToDo = getSurveyToDoRandomSampleGenerator();
        Reply replyBack = getReplyRandomSampleGenerator();

        surveyToDo.setReply(replyBack);
        assertThat(surveyToDo.getReply()).isEqualTo(replyBack);

        surveyToDo.reply(null);
        assertThat(surveyToDo.getReply()).isNull();
    }
}
