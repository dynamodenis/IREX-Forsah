package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.ProgramLevelTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class ProgramLevelTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(ProgramLevel.class);
        ProgramLevel programLevel1 = getProgramLevelSample1();
        ProgramLevel programLevel2 = new ProgramLevel();
        assertThat(programLevel1).isNotEqualTo(programLevel2);

        programLevel2.setId(programLevel1.getId());
        assertThat(programLevel1).isEqualTo(programLevel2);

        programLevel2 = getProgramLevelSample2();
        assertThat(programLevel1).isNotEqualTo(programLevel2);
    }
}
