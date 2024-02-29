package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class QuestionOptionTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static QuestionOption getQuestionOptionSample1() {
        return new QuestionOption().id(1L).name("name1").value("value1");
    }

    public static QuestionOption getQuestionOptionSample2() {
        return new QuestionOption().id(2L).name("name2").value("value2");
    }

    public static QuestionOption getQuestionOptionRandomSampleGenerator() {
        return new QuestionOption().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString()).value(UUID.randomUUID().toString());
    }
}
