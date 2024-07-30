package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;

import org.irex.forsah.constants.SurveyToDoStatusConstants;
import org.irex.forsah.constants.SurveyTypeConstants;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.repository.projections.SurveyToDoBasicProjection;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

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
    " ORDER BY std.year ASC, srv.sectionNumber ASC, srv.type DESC ")
    List<SurveyToDo> findAllByInstitutionId(@Param("institutionId") Long institutionId);

    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :institutionId" +
    "   AND std.status IN (:pStates) " +
    " ORDER BY std.year ASC, srv.sectionNumber ASC, srv.type DESC ")
    List<SurveyToDo> findAllByInstitutionIdAndStatus(@Param("institutionId") Long institutionId, @Param("pStates") List<String> pStates);

    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :pInstitutionId " +
    "   AND srv.type = :pSurveyType " + 
    "   AND srv.sectionNumber = :pSurveySection " + 
    "   AND std.status IN (:pStates) " +
    " ORDER BY std.year ASC, srv.sectionNumber ASC, srv.type DESC ")
    List<SurveyToDo> findOpenByInstitutionIdAndSurveyTypeAndSection(@Param("pInstitutionId") Long pInstitutionId, 
                                                                    @Param("pSurveySection") Integer pSurveySection,
                                                                    @Param("pSurveyType") String pSurveyType,
                                                                    @Param("pStates") List<String> pStates);

    Optional<SurveyToDo> findByInstitutionAndSurveyAndYear(Institution institution, Survey survey, Integer year);

    @Query("select distinct s.year from SurveyToDo s order by s.year desc")
    List<Integer> getAvailableYears();

    @Query("SELECT DISTINCT s.year FROM SurveyToDo s WHERE s.institution.id = :institutionId ORDER BY s.year DESC")
    List<Integer> getAvailableYearsByInstitution(@Param("institutionId") Long institutionId);

    @Query("SELECT std " +
           "FROM SurveyToDo std " +
           "INNER JOIN Survey srv ON std.survey.id = srv.id " +
           "WHERE std.institution.id = :pInstitutionId " +
           "  AND std.locatorId = :pLocatorId " +
           "  AND std.year = :pYear " +
           "  AND srv.type = :pSurveyType " +
           "  AND srv.sectionNumber = :pSurveySection")
    List<SurveyToDo> findOneByFilters(@Param("pInstitutionId") Long pInstitutionId, 
                                      @Param("pLocatorId") Integer pLocatorId, 
                                      @Param("pYear") Integer pYear, 
                                      @Param("pSurveyType") String pSurveyType, 
                                      @Param("pSurveySection") Integer pSurveySection, 
                                      Pageable pageable);


    @Query("SELECT s FROM SurveyToDo s WHERE s.survey.id = :pSurveyId")
    List<SurveyToDo> findAllBySurvey(@Param("pSurveyId") Long pSurveyId);
    
    @Modifying
    @Transactional
    @Query("DELETE FROM SurveyToDo s WHERE s.survey.id = :pSurveyId AND s.status = 'pending'")
    void deleteAllBySurvey(@Param("pSurveyId") Long pSurveyId);



    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :pInstitutionId " +
    "   AND std.year = :pYear " + 
    "   AND std.locatorId = :pLocatorId " + 
    "   AND srv.type = :pSurveyType " + 
    "   AND srv.sectionNumber = :pSurveySection " + 
    "   AND std.status <> '" + SurveyToDoStatusConstants.PENDING + "'" )
    List<SurveyToDo> findNotPendingByInstitutionIdAndYearAndSurveyTypeAndSectionAndLocatorId(@Param("pInstitutionId") Long pInstitutionId, 
                                                                    @Param("pYear") Integer pYear,
                                                                    @Param("pSurveySection") Integer pSurveySection,
                                                                    @Param("pSurveyType") String pSurveyType, 
                                                                    @Param("pLocatorId") Integer pLocatorId);
                                

    @Query("SELECT std " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :pInstitutionId " +
    "   AND std.year = :pYear " +  
    "   AND srv.type = :pSurveyType " + 
    "   AND srv.sectionNumber = :pSurveySection " + 
    "   AND std.status <> '" + SurveyToDoStatusConstants.PENDING + "' ")
    List<SurveyToDo> findNotPendingByInstitutionIdAndYearAndSurveyTypeAndSection(@Param("pInstitutionId") Long pInstitutionId, 
                                                                    @Param("pYear") Integer pYear,
                                                                    @Param("pSurveySection") Integer pSurveySection,
                                                                    @Param("pSurveyType") String pSurveyType);

    @Query("SELECT COUNT(std) " +
    " FROM SurveyToDo std " +
    " WHERE std.institution.id = :pInstitutionId ")
    Long countAllByInstitutionId(@Param("pInstitutionId") Long pInstitutionId);

    @Modifying
    @Transactional
    @Query("DELETE FROM SurveyToDo s WHERE s.institution.id = :pInstitutionId")
    void deleteAllByInstitution(@Param("pInstitutionId") Long pInstitutionId);

    @Query("SELECT std.id as id, std.status as status, std.link as link, std.locatorId as locatorId, std.comment as comment, std.year as year, " +
    " srv.name as surveyName, srv.type as surveyType, srv.sectionNumber as surveySectionNumber " +
    " FROM SurveyToDo std " +
    " INNER JOIN Survey srv ON std.survey.id = srv.id " +
    " WHERE std.institution.id = :pInstitutionId " +
    "   AND std.year = :pYear " +  
    "   AND srv.type = '" + SurveyTypeConstants.DATA_ANALYSIS_SCORING + "' " +
    "   AND std.status = '" + SurveyToDoStatusConstants.APPROVED + "' ")
    List<SurveyToDoBasicProjection> findAllDataAnalysisApproveByInstitutionAndYear(@Param("pInstitutionId") Long pInstitutionId, 
                                                                                   @Param("pYear") Integer pYear);

}
