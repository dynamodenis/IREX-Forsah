package org.irex.forsah.repository;

import org.irex.forsah.domain.QuestionOption;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

/**
 * Spring Data JPA repository for the QuestionOption entity.
 */
@SuppressWarnings("unused")
@Repository
public interface QuestionOptionRepository extends JpaRepository<QuestionOption, Long> {
    
    @Modifying
    @Transactional
    @Query(value = """
        DELETE FROM question_options
        WHERE question_id IN (
            SELECT q.id
            FROM questions q
            WHERE q.survey_id = :pSurveyId
        );
        """, nativeQuery = true)
    void deleteAllBySurvey(@Param("pSurveyId") Long pSurveyId);
}
