package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class AvailableFacilitieTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static AvailableFacilitie getAvailableFacilitieSample1() {
        return new AvailableFacilitie().id(1L).name("name1");
    }

    public static AvailableFacilitie getAvailableFacilitieSample2() {
        return new AvailableFacilitie().id(2L).name("name2");
    }

    public static AvailableFacilitie getAvailableFacilitieRandomSampleGenerator() {
        return new AvailableFacilitie().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString());
    }
}
