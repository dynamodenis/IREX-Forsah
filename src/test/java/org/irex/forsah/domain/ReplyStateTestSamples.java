package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class ReplyStateTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static ReplyState getReplyStateSample1() {
        return new ReplyState().id(1L).name("name1");
    }

    public static ReplyState getReplyStateSample2() {
        return new ReplyState().id(2L).name("name2");
    }

    public static ReplyState getReplyStateRandomSampleGenerator() {
        return new ReplyState().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString());
    }
}
