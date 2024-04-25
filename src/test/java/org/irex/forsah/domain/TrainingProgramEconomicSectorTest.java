package org.irex.forsah.domain;

import static org.assertj.core.api.Assertions.assertThat;
import static org.irex.forsah.domain.TrainingProgramEconomicSectorTestSamples.*;

import org.irex.forsah.web.rest.TestUtil;
import org.junit.jupiter.api.Test;

class TrainingProgramEconomicSectorTest {

    @Test
    void equalsVerifier() throws Exception {
        TestUtil.equalsVerifier(TrainingProgramEconomicSector.class);
        TrainingProgramEconomicSector trainingProgramEconomicSector1 = getTrainingProgramEconomicSectorSample1();
        TrainingProgramEconomicSector trainingProgramEconomicSector2 = new TrainingProgramEconomicSector();
        assertThat(trainingProgramEconomicSector1).isNotEqualTo(trainingProgramEconomicSector2);

        trainingProgramEconomicSector2.setId(trainingProgramEconomicSector1.getId());
        assertThat(trainingProgramEconomicSector1).isEqualTo(trainingProgramEconomicSector2);

        trainingProgramEconomicSector2 = getTrainingProgramEconomicSectorSample2();
        assertThat(trainingProgramEconomicSector1).isNotEqualTo(trainingProgramEconomicSector2);
    }
}
