package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.ApplicationUserTestSamples.*;
import static org.irex.forsah.domain.InstitutionTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class InstitutionTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(Institution.class);
        Institution institution1 = getInstitutionSample1();
        Institution institution2 = new Institution();
        assertThat(institution1).isNotEqualTo(institution2);

        institution2.setId(institution1.getId());
        assertThat(institution1).isEqualTo(institution2);

        institution2 = getInstitutionSample2();
        assertThat(institution1).isNotEqualTo(institution2);
    }

    @Test
    void responsibleUserTest() throws Exception {
        Institution institution = getInstitutionRandomSampleGenerator();
        ApplicationUser applicationUserBack = getApplicationUserRandomSampleGenerator();

        institution.setResponsibleUser(applicationUserBack);
        assertThat(institution.getResponsibleUser()).isEqualTo(applicationUserBack);

        institution.responsibleUser(null);
        assertThat(institution.getResponsibleUser()).isNull();
    }
}
