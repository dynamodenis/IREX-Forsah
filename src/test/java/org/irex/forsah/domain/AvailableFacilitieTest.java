package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.AvailableFacilitieTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class AvailableFacilitieTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(AvailableFacilitie.class);
        AvailableFacilitie availableFacilitie1 = getAvailableFacilitieSample1();
        AvailableFacilitie availableFacilitie2 = new AvailableFacilitie();
        assertThat(availableFacilitie1).isNotEqualTo(availableFacilitie2);

        availableFacilitie2.setId(availableFacilitie1.getId());
        assertThat(availableFacilitie1).isEqualTo(availableFacilitie2);

        availableFacilitie2 = getAvailableFacilitieSample2();
        assertThat(availableFacilitie1).isNotEqualTo(availableFacilitie2);
    }
}
