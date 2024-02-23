package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.ReplyAttachmentTestSamples.*;
import static org.irex.forsah.domain.ReplyTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ReplyAttachmentTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(ReplyAttachment.class);
        ReplyAttachment replyAttachment1 = getReplyAttachmentSample1();
        ReplyAttachment replyAttachment2 = new ReplyAttachment();
        assertThat(replyAttachment1).isNotEqualTo(replyAttachment2);

        replyAttachment2.setId(replyAttachment1.getId());
        assertThat(replyAttachment1).isEqualTo(replyAttachment2);

        replyAttachment2 = getReplyAttachmentSample2();
        assertThat(replyAttachment1).isNotEqualTo(replyAttachment2);
    }

    @Test
    void replyTest() throws Exception {
        ReplyAttachment replyAttachment = getReplyAttachmentRandomSampleGenerator();
        Reply replyBack = getReplyRandomSampleGenerator();

        replyAttachment.setReply(replyBack);
        assertThat(replyAttachment.getReply()).isEqualTo(replyBack);

        replyAttachment.reply(null);
        assertThat(replyAttachment.getReply()).isNull();
    }
}
