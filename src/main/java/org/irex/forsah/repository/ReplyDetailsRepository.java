package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.repository.projections.ScoringMatrixProjection;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

import java.util.List;

/**
 * Spring Data JPA repository for the ReplyDetails entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ReplyDetailsRepository extends JpaRepository<ReplyDetails, Long> {

    @Modifying
    @Transactional
    @Query("DELETE FROM ReplyDetails rd WHERE rd.reply.id = :replyId")
    void deleteByReplyId(@Param("replyId") Long replyId);


    @Query(value =
    """
        select distinct rp.reply_txt, rp.question_x_path, i.name
        from reply_details as rp
            inner join replies as r on rp.reply_id = r.id
            inner join institutions as i on r.institution_id = i.id
            inner join survey_to_dos as sto on r.id = sto.reply_id
            WHERE rp.question_x_path ~ '.*\\/total_score' AND i.id IN :institutions AND sto.year IN :years
            ORDER BY i.name, rp.question_x_path;""", nativeQuery = true)
    List<Object[]> findAllScores(@Param("institutions") List<Integer> institutions, @Param("years") List<Integer> years);

    @Query (value = """
        SELECT substring(rp.question_x_path from 1 for position('fup_section' in rp.question_x_path) + length('fup_section_1') - 1) as root_path,
               SUM(cast(rp.reply_txt as integer)) AS total_score ,
               i.name
        FROM reply_details AS rp
        INNER JOIN replies AS r ON rp.reply_id = r.id
        INNER JOIN institutions AS i ON r.institution_id = i.id
        INNER JOIN survey_to_dos AS sto ON r.id = sto.reply_id
        WHERE rp.question_x_path ~ '.*\\/total_score'
        GROUP BY i.name, root_path
        ORDER BY i.name, root_path;
        """, nativeQuery = true)
    List<Object[]> findBarChartScores();

    @Query(value = """
        SELECT distinct rp.reply_txt, rp.question_x_path, i.name
        FROM reply_details AS rp
        INNER JOIN replies AS r ON rp.reply_id = r.id
        INNER JOIN institutions AS i ON r.institution_id = i.id
        INNER JOIN survey_to_dos AS sto ON r.id = sto.reply_id
        WHERE rp.question_x_path ~ '.*\\/total_score' AND i.name = :institutionName
        ORDER BY i.name, rp.question_x_path;
        """, nativeQuery = true)
    List<Object[]> findReplyInstitutionName(@Param("institutionName") String institutionName);



    @Query(value = """
        WITH sections AS (
            SELECT question AS section, kobo_x_path, survey_id
            FROM questions
            INNER JOIN surveys srv ON questions.survey_id = srv.id
            WHERE kobo_x_path NOT LIKE '%%/%%' -- Select only the questions that do not have '/' in the path, i.e. the roots
                AND (question ~ '^[0-9]+.*$' OR question ~ '^Section [0-9]+.*$')
                AND srv.type = 'data_analysis' -- Select only questions from 'Data Analysis and Scoring' surveys
            ),
            subsections AS (
            SELECT s.section, q.question AS subsection, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN sections s ON q.kobo_x_path LIKE s.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+$' -- Second level (subsection)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_analysis'
            ),
            criteria AS (
            SELECT ss.section, ss.subsection, q.question AS criteria, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN subsections ss ON q.kobo_x_path LIKE ss.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+/[^/]+$' -- Third level (criteria)
                AND (q.question ~ '^[0-9]+.*$' OR q.question ILIKE '%Objective%')
                AND srv.type = 'data_analysis'
            ),
            objectives AS (
            SELECT parent_path, MAX(description) AS objective
            FROM (
                SELECT kobo_x_path, description, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
                -- to get the parent path of the objective, we remove the last part of the path
                FROM questions
                WHERE question = 'Objective'
            ) subquery
            GROUP BY parent_path
            )

            SELECT DISTINCT c.kobo_x_path as koboXPath, c.section as section, c.subsection as subSection, c.criteria as criteria, c.survey_id as surveyId, o.objective as objective
            FROM criteria c
            LEFT JOIN objectives o ON o.parent_path = c.kobo_x_path
            ORDER BY c.kobo_x_path, c.criteria;""", nativeQuery = true)
    List<ScoringMatrixProjection> findScoringMatrix(@Param("institutions") List<Integer> institutions, @Param("years") List<Integer> years);

}
