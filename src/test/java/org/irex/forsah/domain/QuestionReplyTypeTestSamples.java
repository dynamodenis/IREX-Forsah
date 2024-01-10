package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class QuestionReplyTypeTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static QuestionReplyType getQuestionReplyTypeSample1() {
        return new QuestionReplyType().id(1L).name("name1").description("description1");
    }

    public static QuestionReplyType getQuestionReplyTypeSample2() {
        return new QuestionReplyType().id(2L).name("name2").description("description2");
    }

    public static QuestionReplyType getQuestionReplyTypeRandomSampleGenerator() {
        return new QuestionReplyType()
            .id(longCount.incrementAndGet())
            .name(UUID.randomUUID().toString())
            .description(UUID.randomUUID().toString());
    }
}
