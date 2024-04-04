package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class SurveyToDoTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + (2 * Short.MAX_VALUE));

    public static SurveyToDo getSurveyToDoSample1() {
        return new SurveyToDo().id(1L).status("status1").link("link1").localtorId(1).comment("comment1");
    }

    public static SurveyToDo getSurveyToDoSample2() {
        return new SurveyToDo().id(2L).status("status2").link("link2").localtorId(2).comment("comment2");
    }

    public static SurveyToDo getSurveyToDoRandomSampleGenerator() {
        return new SurveyToDo()
            .id(longCount.incrementAndGet())
            .status(UUID.randomUUID().toString())
            .link(UUID.randomUUID().toString())
            .localtorId(intCount.incrementAndGet())
            .comment(UUID.randomUUID().toString());
    }
}
