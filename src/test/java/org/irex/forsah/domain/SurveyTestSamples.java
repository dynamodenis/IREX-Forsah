package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class SurveyTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static Survey getSurveySample1() {
        return new Survey().id(1L).idCode("idCode1").publicLink("publicLink1").name("name1");
    }

    public static Survey getSurveySample2() {
        return new Survey().id(2L).idCode("idCode2").publicLink("publicLink2").name("name2");
    }

    public static Survey getSurveyRandomSampleGenerator() {
        return new Survey()
            .id(longCount.incrementAndGet())
            .idCode(UUID.randomUUID().toString())
            .publicLink(UUID.randomUUID().toString())
            .name(UUID.randomUUID().toString());
    }
}
