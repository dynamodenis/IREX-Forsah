package org.irex.forsah.repository;
import java.util.List;
import java.util.Optional;

import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.SurveyVersion;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

/**
 * Spring Data JPA repository for the SurveyVersion entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyVersionRepository extends JpaRepository<SurveyVersion, Long> {
    Optional<SurveyVersion> findByVersion(String version);

    @Modifying
    @Transactional
    @Query("DELETE FROM SurveyVersion s WHERE s.survey.id = :pSurveyId")
    void deleteAllBySurvey(@Param("pSurveyId") Long pSurveyId);
}
