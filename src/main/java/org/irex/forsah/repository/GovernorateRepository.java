package org.irex.forsah.repository;

import java.util.List;
import org.irex.forsah.domain.Governorate;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Governorate entity.
 */
@SuppressWarnings("unused")
@Repository
public interface GovernorateRepository extends JpaRepository<Governorate, Long> {
    List<Governorate> findAllByRegionId(Long pRegionId);
}
