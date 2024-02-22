package org.irex.forsah.repository;

import java.util.Optional;

import org.irex.forsah.domain.SurveyVersion;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the SurveyVersion entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyVersionRepository extends JpaRepository<SurveyVersion, Long> {
    Optional<SurveyVersion> findByVersion(String version);
}
