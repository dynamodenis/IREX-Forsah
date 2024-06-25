package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class ReplyDetailsTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static ReplyDetails getReplyDetailsSample1() {
        return new ReplyDetails().id(1L).replyTxt("replyTxt1").questionXPath("questionXPath1");
    }

    public static ReplyDetails getReplyDetailsSample2() {
        return new ReplyDetails().id(2L).replyTxt("replyTxt2").questionXPath("questionXPath2");
    }

    public static ReplyDetails getReplyDetailsRandomSampleGenerator() {
        return new ReplyDetails()
            .id(longCount.incrementAndGet())
            .replyTxt(UUID.randomUUID().toString())
            .questionXPath(UUID.randomUUID().toString());
    }
}
