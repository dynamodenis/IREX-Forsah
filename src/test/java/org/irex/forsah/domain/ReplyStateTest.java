package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.ReplyStateTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ReplyStateTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(ReplyState.class);
        ReplyState replyState1 = getReplyStateSample1();
        ReplyState replyState2 = new ReplyState();
        assertThat(replyState1).isNotEqualTo(replyState2);

        replyState2.setId(replyState1.getId());
        assertThat(replyState1).isEqualTo(replyState2);

        replyState2 = getReplyStateSample2();
        assertThat(replyState1).isNotEqualTo(replyState2);
    }
}
