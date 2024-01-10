package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.QuestionTestSamples.*;
import static org.irex.forsah.domain.ReplyDetailsTestSamples.*;
import static org.irex.forsah.domain.ReplyTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ReplyDetailsTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(ReplyDetails.class);
        ReplyDetails replyDetails1 = getReplyDetailsSample1();
        ReplyDetails replyDetails2 = new ReplyDetails();
        assertThat(replyDetails1).isNotEqualTo(replyDetails2);

        replyDetails2.setId(replyDetails1.getId());
        assertThat(replyDetails1).isEqualTo(replyDetails2);

        replyDetails2 = getReplyDetailsSample2();
        assertThat(replyDetails1).isNotEqualTo(replyDetails2);
    }

    @Test
    void replyTest() throws Exception {
        ReplyDetails replyDetails = getReplyDetailsRandomSampleGenerator();
        Reply replyBack = getReplyRandomSampleGenerator();

        replyDetails.setReply(replyBack);
        assertThat(replyDetails.getReply()).isEqualTo(replyBack);

        replyDetails.reply(null);
        assertThat(replyDetails.getReply()).isNull();
    }

    @Test
    void questionTest() throws Exception {
        ReplyDetails replyDetails = getReplyDetailsRandomSampleGenerator();
        Question questionBack = getQuestionRandomSampleGenerator();

        replyDetails.setQuestion(questionBack);
        assertThat(replyDetails.getQuestion()).isEqualTo(questionBack);

        replyDetails.question(null);
        assertThat(replyDetails.getQuestion()).isNull();
    }
}
