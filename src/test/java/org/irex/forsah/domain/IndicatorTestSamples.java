package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicLong;

public class IndicatorTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));

    public static Indicator getIndicatorSample1() {
        return new Indicator().id(1L).name("name1").code("code1").description("description1");
    }

    public static Indicator getIndicatorSample2() {
        return new Indicator().id(2L).name("name2").code("code2").description("description2");
    }

    public static Indicator getIndicatorRandomSampleGenerator() {
        return new Indicator()
            .id(longCount.incrementAndGet())
            .name(UUID.randomUUID().toString())
            .code(UUID.randomUUID().toString())
            .description(UUID.randomUUID().toString());
    }
}
