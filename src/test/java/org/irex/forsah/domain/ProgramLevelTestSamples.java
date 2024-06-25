package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class ProgramLevelTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static ProgramLevel getProgramLevelSample1() {
        return new ProgramLevel().id(1L).name("name1");
    }

    public static ProgramLevel getProgramLevelSample2() {
        return new ProgramLevel().id(2L).name("name2");
    }

    public static ProgramLevel getProgramLevelRandomSampleGenerator() {
        return new ProgramLevel().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString());
    }
}
