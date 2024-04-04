package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class SurveyToDoTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static SurveyToDo getSurveyToDoSample1() {
        return new SurveyToDo().id(1L).status("status1");
    }

    public static SurveyToDo getSurveyToDoSample2() {
        return new SurveyToDo().id(2L).status("status2");
    }

    public static SurveyToDo getSurveyToDoRandomSampleGenerator() {
        return new SurveyToDo().id(longCount.incrementAndGet()).status(UUID.randomUUID().toString());
    }
}
