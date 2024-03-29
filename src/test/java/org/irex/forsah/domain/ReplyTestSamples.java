package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class ReplyTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + (2 * Short.MAX_VALUE));

    public static Reply getReplySample1() {
        return new Reply().id(1L).reviewComment("reviewComment1").locatorId(1);
    }

    public static Reply getReplySample2() {
        return new Reply().id(2L).reviewComment("reviewComment2").locatorId(2);
    }

    public static Reply getReplyRandomSampleGenerator() {
        return new Reply()
            .id(longCount.incrementAndGet())
            .reviewComment(UUID.randomUUID().toString())
            .locatorId(intCount.incrementAndGet());
    }
}
