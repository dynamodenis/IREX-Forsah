package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.GovernorateTestSamples.*;
import static org.irex.forsah.domain.RegionTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class GovernorateTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Governorate.class);
        Governorate governorate1 = getGovernorateSample1();
        Governorate governorate2 = new Governorate();
        assertThat(governorate1).isNotEqualTo(governorate2);

        governorate2.setId(governorate1.getId());
        assertThat(governorate1).isEqualTo(governorate2);

        governorate2 = getGovernorateSample2();
        assertThat(governorate1).isNotEqualTo(governorate2);
    }

    @Test
    void regionTest() throws Exception {
        Governorate governorate = getGovernorateRandomSampleGenerator();
        Region regionBack = getRegionRandomSampleGenerator();

        governorate.setRegion(regionBack);
        assertThat(governorate.getRegion()).isEqualTo(regionBack);

        governorate.region(null);
        assertThat(governorate.getRegion()).isNull();
    }
}
