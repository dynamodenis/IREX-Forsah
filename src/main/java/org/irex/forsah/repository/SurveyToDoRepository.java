package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;

import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the SurveyToDo entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyToDoRepository extends JpaRepository<SurveyToDo, Long> {
    List<SurveyToDo> findAllByInstitutionId(Long institutionId);

    List<SurveyToDo> findAllByInstitutionIdAndStatus(Long institutionId, String status);

    Optional<SurveyToDo> findByInstitutionAndSurveyAndYear(Institution institution, Survey survey, Integer year);

    @Query("select distinct s.year from SurveyToDo s order by s.year desc")
    List<Integer> getAvailableYears();
}
