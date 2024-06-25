package org.irex.forsah.repository;

import org.irex.forsah.domain.TrainingProgramEconomicSector;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the TrainingProgramEconomicSector entity.
 */
@SuppressWarnings("unused")
@Repository
public interface TrainingProgramEconomicSectorRepository extends JpaRepository<TrainingProgramEconomicSector, Long> {}
