package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;

import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the SurveyToDo entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyToDoRepository extends JpaRepository<SurveyToDo, Long>, JpaSpecificationExecutor<SurveyToDo> {
    
    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :institutionId " +
    " ORDER BY std.year ASC, srv.name ASC ")
    List<SurveyToDo> findAllByInstitutionId(@Param("institutionId") Long institutionId);

    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :institutionId and std.status = :status " +
    " ORDER BY std.year ASC, srv.name ASC ")
    List<SurveyToDo> findAllByInstitutionIdAndStatus(@Param("institutionId") Long institutionId, @Param("status") String status);

    Optional<SurveyToDo> findByInstitutionAndSurveyAndYear(Institution institution, Survey survey, Integer year);

    @Query("select distinct s.year from SurveyToDo s order by s.year desc")
    List<Integer> getAvailableYears();

    @Query("SELECT DISTINCT s.year FROM SurveyToDo s WHERE s.institution.id = :institutionId ORDER BY s.year DESC")
    List<Integer> getAvailableYearsByInstitution(@Param("institutionId") Long institutionId);
}
