package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.InstitutionTestSamples.*;
import static org.irex.forsah.domain.ReplyAttachmentTestSamples.*;
import static org.irex.forsah.domain.ReplyDetailsTestSamples.*;
import static org.irex.forsah.domain.ReplyTestSamples.*;
import static org.irex.forsah.domain.SurveyTestSamples.*;

import java.util.HashSet;
import java.util.Set;
import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ReplyTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Reply.class);
        Reply reply1 = getReplySample1();
        Reply reply2 = new Reply();
        assertThat(reply1).isNotEqualTo(reply2);

        reply2.setId(reply1.getId());
        assertThat(reply1).isEqualTo(reply2);

        reply2 = getReplySample2();
        assertThat(reply1).isNotEqualTo(reply2);
    }

    @Test
    void surveyTest() throws Exception {
        Reply reply = getReplyRandomSampleGenerator();
        Survey surveyBack = getSurveyRandomSampleGenerator();

        reply.setSurvey(surveyBack);
        assertThat(reply.getSurvey()).isEqualTo(surveyBack);

        reply.survey(null);
        assertThat(reply.getSurvey()).isNull();
    }

    @Test
    void institutionTest() throws Exception {
        Reply reply = getReplyRandomSampleGenerator();
        Institution institutionBack = getInstitutionRandomSampleGenerator();

        reply.setInstitution(institutionBack);
        assertThat(reply.getInstitution()).isEqualTo(institutionBack);

        reply.institution(null);
        assertThat(reply.getInstitution()).isNull();
    }

    @Test
    void replyDetailsTest() throws Exception {
        Reply reply = getReplyRandomSampleGenerator();
        ReplyDetails replyDetailsBack = getReplyDetailsRandomSampleGenerator();

        reply.addReplyDetails(replyDetailsBack);
        assertThat(reply.getReplyDetails()).containsOnly(replyDetailsBack);
        assertThat(replyDetailsBack.getReply()).isEqualTo(reply);

        reply.removeReplyDetails(replyDetailsBack);
        assertThat(reply.getReplyDetails()).doesNotContain(replyDetailsBack);
        assertThat(replyDetailsBack.getReply()).isNull();

        reply.replyDetails(new HashSet<>(Set.of(replyDetailsBack)));
        assertThat(reply.getReplyDetails()).containsOnly(replyDetailsBack);
        assertThat(replyDetailsBack.getReply()).isEqualTo(reply);

        reply.setReplyDetails(new HashSet<>());
        assertThat(reply.getReplyDetails()).doesNotContain(replyDetailsBack);
        assertThat(replyDetailsBack.getReply()).isNull();
    }

    @Test
    void replyAttachmentTest() throws Exception {
        Reply reply = getReplyRandomSampleGenerator();
        ReplyAttachment replyAttachmentBack = getReplyAttachmentRandomSampleGenerator();

        reply.addReplyAttachment(replyAttachmentBack);
        assertThat(reply.getReplyAttachments()).containsOnly(replyAttachmentBack);
        assertThat(replyAttachmentBack.getReply()).isEqualTo(reply);

        reply.removeReplyAttachment(replyAttachmentBack);
        assertThat(reply.getReplyAttachments()).doesNotContain(replyAttachmentBack);
        assertThat(replyAttachmentBack.getReply()).isNull();

        reply.replyAttachments(new HashSet<>(Set.of(replyAttachmentBack)));
        assertThat(reply.getReplyAttachments()).containsOnly(replyAttachmentBack);
        assertThat(replyAttachmentBack.getReply()).isEqualTo(reply);

        reply.setReplyAttachments(new HashSet<>());
        assertThat(reply.getReplyAttachments()).doesNotContain(replyAttachmentBack);
        assertThat(replyAttachmentBack.getReply()).isNull();
    }
}
