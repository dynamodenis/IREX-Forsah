package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.QuestionReplyTypeTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class QuestionReplyTypeTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(QuestionReplyType.class);
        QuestionReplyType questionReplyType1 = getQuestionReplyTypeSample1();
        QuestionReplyType questionReplyType2 = new QuestionReplyType();
        assertThat(questionReplyType1).isNotEqualTo(questionReplyType2);

        questionReplyType2.setId(questionReplyType1.getId());
        assertThat(questionReplyType1).isEqualTo(questionReplyType2);

        questionReplyType2 = getQuestionReplyTypeSample2();
        assertThat(questionReplyType1).isNotEqualTo(questionReplyType2);
    }
}
