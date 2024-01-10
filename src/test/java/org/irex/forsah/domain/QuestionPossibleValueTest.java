package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.QuestionPossibleValueTestSamples.*;
import static org.irex.forsah.domain.QuestionTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class QuestionPossibleValueTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(QuestionPossibleValue.class);
        QuestionPossibleValue questionPossibleValue1 = getQuestionPossibleValueSample1();
        QuestionPossibleValue questionPossibleValue2 = new QuestionPossibleValue();
        assertThat(questionPossibleValue1).isNotEqualTo(questionPossibleValue2);

        questionPossibleValue2.setId(questionPossibleValue1.getId());
        assertThat(questionPossibleValue1).isEqualTo(questionPossibleValue2);

        questionPossibleValue2 = getQuestionPossibleValueSample2();
        assertThat(questionPossibleValue1).isNotEqualTo(questionPossibleValue2);
    }

    @Test
    void questionTest() throws Exception {
        QuestionPossibleValue questionPossibleValue = getQuestionPossibleValueRandomSampleGenerator();
        Question questionBack = getQuestionRandomSampleGenerator();

        questionPossibleValue.setQuestion(questionBack);
        assertThat(questionPossibleValue.getQuestion()).isEqualTo(questionBack);

        questionPossibleValue.question(null);
        assertThat(questionPossibleValue.getQuestion()).isNull();
    }
}
