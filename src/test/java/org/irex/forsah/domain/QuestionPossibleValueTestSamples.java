package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class QuestionPossibleValueTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + (2 * Short.MAX_VALUE));

    public static QuestionPossibleValue getQuestionPossibleValueSample1() {
        return new QuestionPossibleValue().id(1L).value("value1").order(1);
    }

    public static QuestionPossibleValue getQuestionPossibleValueSample2() {
        return new QuestionPossibleValue().id(2L).value("value2").order(2);
    }

    public static QuestionPossibleValue getQuestionPossibleValueRandomSampleGenerator() {
        return new QuestionPossibleValue()
            .id(longCount.incrementAndGet())
            .value(UUID.randomUUID().toString())
            .order(intCount.incrementAndGet());
    }
}
