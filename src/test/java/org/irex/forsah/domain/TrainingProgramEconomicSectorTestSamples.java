package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class TrainingProgramEconomicSectorTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static TrainingProgramEconomicSector getTrainingProgramEconomicSectorSample1() {
        return new TrainingProgramEconomicSector().id(1L).name("name1");
    }

    public static TrainingProgramEconomicSector getTrainingProgramEconomicSectorSample2() {
        return new TrainingProgramEconomicSector().id(2L).name("name2");
    }

    public static TrainingProgramEconomicSector getTrainingProgramEconomicSectorRandomSampleGenerator() {
        return new TrainingProgramEconomicSector().id(longCount.incrementAndGet()).name(UUID.randomUUID().toString());
    }
}
