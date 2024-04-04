package org.irex.forsah.repository;
import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Question;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Question entity.
 */
@SuppressWarnings("unused")
@Repository
public interface QuestionRepository extends JpaRepository<Question, Long> {
    List<Question> findBySurveyId(Long surveyId);
    Optional<Question> findByKoboXPathAndSurveyId(String koboXPath, Long surveyId);
}
