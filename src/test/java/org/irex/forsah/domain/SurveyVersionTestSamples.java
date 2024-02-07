package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class SurveyVersionTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static SurveyVersion getSurveyVersionSample1() {
        return new SurveyVersion().id(1L).version("version1");
    }

    public static SurveyVersion getSurveyVersionSample2() {
        return new SurveyVersion().id(2L).version("version2");
    }

    public static SurveyVersion getSurveyVersionRandomSampleGenerator() {
        return new SurveyVersion().id(longCount.incrementAndGet()).version(UUID.randomUUID().toString());
    }
}
