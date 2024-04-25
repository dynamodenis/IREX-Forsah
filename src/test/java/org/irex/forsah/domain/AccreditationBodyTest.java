package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.AccreditationBodyTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class AccreditationBodyTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(AccreditationBody.class);
        AccreditationBody accreditationBody1 = getAccreditationBodySample1();
        AccreditationBody accreditationBody2 = new AccreditationBody();
        assertThat(accreditationBody1).isNotEqualTo(accreditationBody2);

        accreditationBody2.setId(accreditationBody1.getId());
        assertThat(accreditationBody1).isEqualTo(accreditationBody2);

        accreditationBody2 = getAccreditationBodySample2();
        assertThat(accreditationBody1).isNotEqualTo(accreditationBody2);
    }
}
