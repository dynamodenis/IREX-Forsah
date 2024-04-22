package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class AccreditationBodyTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static AccreditationBody getAccreditationBodySample1() {
        return new AccreditationBody().id(1L).name("name1");
    }

    public static AccreditationBody getAccreditationBodySample2() {
        return new AccreditationBody().id(2L).name("name2");
    }

    public static AccreditationBody getAccreditationBodyRandomSampleGenerator() {
        return new AccreditationBody().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString());
    }
}
