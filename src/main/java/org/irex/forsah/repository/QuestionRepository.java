package org.irex.forsah.repository;
import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Question;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

/**
 * Spring Data JPA repository for the Question entity.
 */
@SuppressWarnings("unused")
@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findBySurveyId(Long surveyId);
    Optional<Question> findByKoboXPathAndSurveyId(String koboXPath, Long surveyId);

    @Modifying
    @Transactional
    @Query("DELETE FROM Question q WHERE q.survey.id = :pSurveyId")
    void deleteAllBySurvey(@Param("pSurveyId") Long pSurveyId);
}
