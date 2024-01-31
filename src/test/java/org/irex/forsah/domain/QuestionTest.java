package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.IndicatorTestSamples.*;
import static org.irex.forsah.domain.QuestionPossibleValueTestSamples.*;
import static org.irex.forsah.domain.QuestionReplyTypeTestSamples.*;
import static org.irex.forsah.domain.QuestionTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;

import java.util.HashSet;
import java.util.Set;
import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class QuestionTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Question.class);
        Question question1 = getQuestionSample1();
        Question question2 = new Question();
        assertThat(question1).isNotEqualTo(question2);

        question2.setId(question1.getId());
        assertThat(question1).isEqualTo(question2);

        question2 = getQuestionSample2();
        assertThat(question1).isNotEqualTo(question2);
    }

    @Test
    void surveyTest() throws Exception {
        Question question = getQuestionRandomSampleGenerator();
        Survey surveyBack = getSurveyRandomSampleGenerator();

        question.setSurvey(surveyBack);
        assertThat(question.getSurvey()).isEqualTo(surveyBack);

        question.survey(null);
        assertThat(question.getSurvey()).isNull();
    }

    @Test
    void questionReplyTypeTest() throws Exception {
        Question question = getQuestionRandomSampleGenerator();
        QuestionReplyType questionReplyTypeBack = getQuestionReplyTypeRandomSampleGenerator();

        question.setQuestionReplyType(questionReplyTypeBack);
        assertThat(question.getQuestionReplyType()).isEqualTo(questionReplyTypeBack);

        question.questionReplyType(null);
        assertThat(question.getQuestionReplyType()).isNull();
    }

    @Test
    void indicatorTest() throws Exception {
        Question question = getQuestionRandomSampleGenerator();
        Indicator indicatorBack = getIndicatorRandomSampleGenerator();

        question.setIndicator(indicatorBack);
        assertThat(question.getIndicator()).isEqualTo(indicatorBack);

        question.indicator(null);
        assertThat(question.getIndicator()).isNull();
    }

    @Test
    void possibleValuesTest() throws Exception {
        Question question = getQuestionRandomSampleGenerator();
        QuestionPossibleValue questionPossibleValueBack = getQuestionPossibleValueRandomSampleGenerator();

        question.addPossibleValues(questionPossibleValueBack);
        assertThat(question.getPossibleValues()).containsOnly(questionPossibleValueBack);
        assertThat(questionPossibleValueBack.getQuestion()).isEqualTo(question);

        question.removePossibleValues(questionPossibleValueBack);
        assertThat(question.getPossibleValues()).doesNotContain(questionPossibleValueBack);
        assertThat(questionPossibleValueBack.getQuestion()).isNull();

        question.possibleValues(new HashSet<>(Set.of(questionPossibleValueBack)));
        assertThat(question.getPossibleValues()).containsOnly(questionPossibleValueBack);
        assertThat(questionPossibleValueBack.getQuestion()).isEqualTo(question);

        question.setPossibleValues(new HashSet<>());
        assertThat(question.getPossibleValues()).doesNotContain(questionPossibleValueBack);
        assertThat(questionPossibleValueBack.getQuestion()).isNull();
    }
}
