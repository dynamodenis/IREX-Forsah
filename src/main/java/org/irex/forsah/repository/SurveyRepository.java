package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Survey;
import org.irex.forsah.repository.projections.SurveyInstitutionProjection;
import org.irex.forsah.repository.projections.SurveyItemListProjection;
import org.irex.forsah.repository.projections.SurveyProjection;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Survey entity.
 *
 * When extending this class, extend SurveyRepositoryWithBagRelationships too.
 * For more information refer to https://github.com/jhipster/generator-jhipster/issues/17990.
 */
@Repository
public interface SurveyRepository extends SurveyRepositoryWithBagRelationships, JpaRepository<Survey, Long> {
    default Optional<Survey> findOneWithEagerRelationships(Long id) {
        return this.fetchBagRelationships(this.findById(id));
    }

    default List<Survey> findAllWithEagerRelationships() {
        return this.fetchBagRelationships(this.findAll());
    }

    default Page<Survey> findAllWithEagerRelationships(Pageable pageable) {
        return this.fetchBagRelationships(this.findAll(pageable));
    }

    Optional<Survey> findByIdCode(String idCode);

    @Query("SELECT s FROM Survey s WHERE s.publicLink IS NULL OR s.publicLink = ''")
    List<Survey> findByPublicLinkIsNullOrEmpty();


    default List<Survey> findAllByInstitutionId(int pInstitutionId) {
        return this.fetchBagRelationships(pInstitutionId);
    }
    
    default List<Survey> findAllByInstitutionIdAndType(int pInstitutionId, String pType) {        
        List<Survey> list = this.fetchBagRelationships(pInstitutionId);
        if (pType != null && !pType.isEmpty()) {
            list.removeIf(s -> s.getType() == null || !s.getType().equals(pType));
        }
        list.sort((s1, s2) -> s1.getName().compareTo(s2.getName()));
        return list;
    }



    @Query("SELECT ins.name as institutionName, s.name as surveyName, std.locatorId as locatorId, std.link as link, std.status as status, std.comment as comment, " +
        " std.year, s.idCode as surveyKoboIdStr, r.koboIdResponse as replyKoboId, std.year as todoYear, std.id as todoId, r.reviewComment as reviewComment, " +
        " s.sectionNumber as sectionNumber, s.type as type " +
        " FROM Institution ins " +
        "   INNER JOIN ins.users ru " +
        "   INNER JOIN SurveyToDo std ON ins.id = std.institution.id " +
        "   LEFT JOIN Survey s ON std.survey.id = s.id " +
        "   LEFT JOIN Reply r ON std.reply.id = r.id " +
        " WHERE ru.id = :userId " + 
        " ORDER BY std.year ASC, s.sectionNumber ASC, s.type DESC ")
    List<UserSurveyProjection> findSurveysToDoByUser(@Param("userId") Long userId);

    @Query("SELECT ins.name as institutionName, s.name as surveyName, std.locatorId as locatorId, std.link as link, std.status as status, std.comment as comment, " +
        " s.idCode as surveyKoboIdStr, r.koboIdResponse as replyKoboId, std.year as todoYear, std.id as todoId, r.reviewComment as reviewComment, " +
        " s.sectionNumber as sectionNumber, s.type as type " +
        " FROM Institution ins " +
        "   INNER JOIN ins.users ru " +
        "   INNER JOIN SurveyToDo std ON ins.id = std.institution.id " +
        "   LEFT JOIN Survey s ON std.survey.id = s.id " +
        "   LEFT JOIN Reply r ON std.reply.id = r.id " +
        " GROUP BY ins.name, s.name, std.locatorId, std.link, std.status, std.comment, s.idCode, r.koboIdResponse, " +
        "   std.year, std.id, r.reviewComment, s.sectionNumber, s.type " + 
        " ORDER BY std.year ASC, s.sectionNumber ASC, s.type DESC ")
    List<UserSurveyProjection> findAllSurveys();

    @Query(value =
        """
        SELECT srv.id, srv.name, srv.type, srv.activated, srv.section_number as sectionNumber, ins.id as institutionId, 
            ins.name as institutionName, ins.acronym as institutionAcronym
        FROM surveys srv
            LEFT JOIN rel_surveys__institution rsi on srv.id = rsi.surveys_id
            LEFT JOIN institutions ins on rsi.institution_id = ins.id
        """, nativeQuery = true)
    List<SurveyItemListProjection> findAllToList();

    @Query(value =
        """
        SELECT srv.id, srv.name, srv.type, srv.activated, srv.section_number as sectionNumber, srv.id_code as idCode, srv.public_link as publicLink,
            ins.id as institutionId, ins.name as institutionName, ins.acronym as institutionAcronym
        FROM surveys srv
            LEFT JOIN rel_surveys__institution rsi on srv.id = rsi.surveys_id
            LEFT JOIN institutions ins on rsi.institution_id = ins.id
        WHERE srv.id = :surveyId
        """, nativeQuery = true)
    List<SurveyProjection> findOneById(@Param("surveyId") Long surveyId);

    @Query(value =
        """
        SELECT s.id as surveyId, s.name as surveyName, rsi.institution_id as institutionId
        FROM surveys s
            INNER JOIN rel_surveys__institution rsi on s.id = rsi.surveys_id
        WHERE rsi.institution_id = :institutionId
        """, nativeQuery = true)
    List<SurveyInstitutionProjection> findAllByInstitution(@Param("institutionId") Long institutionId); 

}
