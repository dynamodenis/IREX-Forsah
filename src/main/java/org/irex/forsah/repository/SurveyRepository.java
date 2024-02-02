package org.irex.forsah.repository;

import java.util.Optional;

import org.irex.forsah.domain.Survey;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Survey entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyRepository extends JpaRepository<Survey, Long> {
    Optional<Survey> findByIdCode(String idCode);
}
