package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.IndicatorTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class IndicatorTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Indicator.class);
        Indicator indicator1 = getIndicatorSample1();
        Indicator indicator2 = new Indicator();
        assertThat(indicator1).isNotEqualTo(indicator2);

        indicator2.setId(indicator1.getId());
        assertThat(indicator1).isEqualTo(indicator2);

        indicator2 = getIndicatorSample2();
        assertThat(indicator1).isNotEqualTo(indicator2);
    }
}
