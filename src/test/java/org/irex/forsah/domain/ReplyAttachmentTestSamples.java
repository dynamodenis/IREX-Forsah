package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class ReplyAttachmentTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static ReplyAttachment getReplyAttachmentSample1() {
        return new ReplyAttachment().id(1L).fileName("fileName1").url("url1");
    }

    public static ReplyAttachment getReplyAttachmentSample2() {
        return new ReplyAttachment().id(2L).fileName("fileName2").url("url2");
    }

    public static ReplyAttachment getReplyAttachmentRandomSampleGenerator() {
        return new ReplyAttachment()
            .id(longCount.incrementAndGet())
            .fileName(UUID.randomUUID().toString())
            .url(UUID.randomUUID().toString());
    }
}
