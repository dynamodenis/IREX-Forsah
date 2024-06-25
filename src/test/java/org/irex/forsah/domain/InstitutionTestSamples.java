package org.irex.forsah.domain;

import java.util.Random;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;

public class InstitutionTestSamples {

    private static final Random random = new Random();
    private static final AtomicLong longCount = new AtomicLong(random.nextInt() + (2 * Integer.MAX_VALUE));
    private static final AtomicInteger intCount = new AtomicInteger(random.nextInt() + (2 * Short.MAX_VALUE));

    public static Institution getInstitutionSample1() {
        return new Institution()
            .id(1L)
            .name("name1")
            .comment("comment1")
            //.logo("logo1")
            .address("address1")
            .otherLocations("otherLocations1")
            .focalPointName("focalPointName1")
            .email("email1")
            .mobilePhone("mobilePhone1")
            .telephone("telephone1")
            .yearEstablishment(1)
            .numberPrograms(1)
            .numberFullTimeStudents(1)
            .numberPartTimeStudents(1)
            .ageGroups("ageGroups1");
    }

    public static Institution getInstitutionSample2() {
        return new Institution()
            .id(2L)
            .name("name2")
            .comment("comment2")
            //.logo("logo2")
            .address("address2")
            .otherLocations("otherLocations2")
            .focalPointName("focalPointName2")
            .email("email2")
            .mobilePhone("mobilePhone2")
            .telephone("telephone2")
            .yearEstablishment(2)
            .numberPrograms(2)
            .numberFullTimeStudents(2)
            .numberPartTimeStudents(2)
            .ageGroups("ageGroups2");
    }

    public static Institution getInstitutionRandomSampleGenerator() {
        return new Institution()
            .id(longCount.incrementAndGet())
            .name(UUID.randomUUID().toString())
            .comment(UUID.randomUUID().toString())
            //.logo(UUID.randomUUID().toString())
            .address(UUID.randomUUID().toString())
            .otherLocations(UUID.randomUUID().toString())
            .focalPointName(UUID.randomUUID().toString())
            .email(UUID.randomUUID().toString())
            .mobilePhone(UUID.randomUUID().toString())
            .telephone(UUID.randomUUID().toString())
            .yearEstablishment(intCount.incrementAndGet())
            .numberPrograms(intCount.incrementAndGet())
            .numberFullTimeStudents(intCount.incrementAndGet())
            .numberPartTimeStudents(intCount.incrementAndGet())
            .ageGroups(UUID.randomUUID().toString());
    }
}
