package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;

import org.irex.forsah.domain.Institution;
import org.irex.forsah.domain.Reply;
import org.irex.forsah.domain.Survey;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Reply entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ReplyRepository extends JpaRepository<Reply, Long> {

    @Query("select reply from Reply reply where reply.reviewUser.login = ?#{authentication.name}")
    List<Reply> findByReviewUserIsCurrentUser();

    @Query("select reply from Reply reply where reply.submitterUser.login = ?#{authentication.name}")
    List<Reply> findBySubmitterUserIsCurrentUser();

    long countBySurveyId(Long surveyId);

    @Query("SELECT r " +
        "FROM Reply r " +
        "WHERE r.survey.id = :surveyId")
    List<Reply> allBySurveyId(@Param("surveyId") Long surveyId);

    @Query("SELECT r " +
        "FROM Reply r " +
        "WHERE r.koboIdResponse = :koboIdResponse")
    Reply findByKoboIdResponse(@Param("koboIdResponse") Long koboIdResponse);

    @Query("SELECT r " +
        "FROM Reply r " +
        "WHERE r.institution.id = :institutionId")
    List<Reply> allByInstitutionId(@Param("institutionId") Long institutionId);
}
