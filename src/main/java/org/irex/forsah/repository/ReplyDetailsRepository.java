package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyDetails;
import org.irex.forsah.repository.projections.ScoringMatrixRepliesInstiProjection;
import org.irex.forsah.repository.projections.ScoringMatrixRowProjection;
import org.irex.forsah.repository.projections.TableBandingCriteriaProjection;
import org.irex.forsah.repository.projections.TableReviewTemplateProjection;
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
        SELECT DISTINCT rp.reply_txt, rp.question_x_path, COALESCE(i.acronym, i.name) AS institution, i.name, i.acronym
        FROM reply_details AS rp
        INNER JOIN replies AS r ON rp.reply_id = r.id
        INNER JOIN institutions AS i ON r.institution_id = i.id
        INNER JOIN survey_to_dos AS sto ON r.id = sto.reply_id
        WHERE rp.question_x_path ~ '.*\\/total_score' AND i.id IN :institutions AND sto.year IN :years
        ORDER BY i.name, i.acronym, rp.question_x_path;""", nativeQuery = true)
    List<Object[]> findAllScores(@Param("institutions") List<Integer> institutions, @Param("years") List<Integer> years);

    @Query(value = """
         SELECT substring(rp.question_x_path from 1 for position('fup_section' in rp.question_x_path) + length('fup_section_1') - 1) as root_path,
                SUM(cast(rp.reply_txt as integer)) AS total_score ,
                COALESCE(i.acronym, i.name) AS institution, i.acronym
         FROM reply_details AS rp
         INNER JOIN replies AS r ON rp.reply_id = r.id
         INNER JOIN institutions AS i ON r.institution_id = i.id
         INNER JOIN survey_to_dos AS sto ON r.id = sto.reply_id
         WHERE rp.question_x_path ~ '.*\\/total_score'  AND i.id IN :institutions AND sto.year IN :years
         GROUP BY i.name, i.acronym, root_path
         ORDER BY i.name, root_path;
        \s""", nativeQuery = true)
    List<Object[]> findBarChartScores(@Param("institutions") List<Integer> institutions, @Param("years") List<Integer> years);

    @Query(value = """
        SELECT distinct rp.reply_txt, rp.question_x_path, i.name
        FROM reply_details AS rp
        INNER JOIN replies AS r ON rp.reply_id = r.id
        INNER JOIN institutions AS i ON r.institution_id = i.id
        INNER JOIN survey_to_dos AS sto ON r.id = sto.reply_id
        WHERE rp.question_x_path ~ '.*\\/total_score' AND (i.name = :institutionName or i.acronym = :institutionName)
        ORDER BY i.name, rp.question_x_path;
        """, nativeQuery = true)
    List<Object[]> findReplyInstitutionName(@Param("institutionName") String institutionName);


    /*
     * This query is used to get the data for the scoring matrix table. It returns the sections, subsections, criteria, objectives
     */
    //#region Query
    @Query(value = """
        WITH sections AS (
            SELECT question AS section, kobo_x_path, survey_id
            FROM questions
            INNER JOIN surveys srv ON questions.survey_id = srv.id
            WHERE kobo_x_path NOT LIKE '%%/%%' -- Select only the questions that do not have '/' in the path, i.e. the roots
                AND (question ~ '^[0-9]+.*$' OR question ~ '^Section [0-9]+.*$')
                AND srv.type = 'data_analysis' -- Select only questions from 'Data Analysis and Scoring' surveys
                AND srv.name NOT ILIKE '%test%'
            ),
            subsections AS (
            SELECT s.section, q.question AS subsection, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN sections s ON q.kobo_x_path LIKE s.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+$' -- Second level (subsection)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_analysis'
                AND srv.name NOT ILIKE '%test%'
            ),
            criteria AS (
            SELECT ss.section, ss.subsection, q.question AS criteria, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN subsections ss ON q.kobo_x_path LIKE ss.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+/[^/]+$' -- Third level (criteria)
                AND (q.question ~ '^[0-9]+.*$' OR q.question ILIKE '%Objective%')
                AND srv.type = 'data_analysis'
                AND srv.name NOT ILIKE '%test%'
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
    // #endregion
    List<ScoringMatrixRowProjection> findScoringMatrixRows();


    /*
     * This query is used to get the data FROM REPLIES for the scoring matrix table. 
     * It returns the scores, capacity building requirements and facilitator comments for instituion received in the parameters
     */
    // #region Query to Check directly in the database
    /*
     WITH xPathSources AS (
        SELECT unnest(ARRAY[
            'fup_section_1/fup_section_1_1/fup_section_1_1_1',
            'fup_section_1/fup_section_1_1/fup_section_1_1_2',
            'fup_section_1/fup_section_1_1/fup_section_1_1_3',
            'fup_section_1/fup_section_1_2/fup_section_1_2_2'
        ]) AS xPathSource
    )
    SELECT
        r.survey_id AS surveyId,
        r.institution_id AS institutionId,
        i.name AS institutionName,
        xp.xPathSource AS XPathSource,
        MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_score_[0-9_]+' AND rd.question_x_path NOT LIKE '%fup_score_category%' THEN rd.reply_txt END) AS score,
        MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_capacity_building_requirements%' THEN rd.reply_txt END) AS capacityBuilding,
        MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_facilitator_comments%' THEN rd.reply_txt END) AS facilitatorComments
    FROM
        replies AS r
        INNER JOIN survey_to_dos AS std ON r.id = std.reply_id
        INNER JOIN reply_details AS rd ON r.id = rd.reply_id
        INNER JOIN public.institutions i on i.id = r.institution_id
        CROSS JOIN xPathSources xp
    WHERE
        std.status <> '' -- std.status = 'approved'
        AND std.year IN (2024, 2025, 2026, 2027)
        AND r.institution_id IN (SELECT id FROM institutions)
        AND r.survey_id = 1003
        AND rd.question_x_path SIMILAR TO xp.xPathSource || '%'
    GROUP BY r.survey_id, r.institution_id,i.name, xp.xPathSource
    ORDER BY r.institution_id, xp.xPathSource;
     */
    //#endregion

    // #region Query
    @Query(value = """
        SELECT
            r.survey_id AS surveyId,
            r.institution_id AS institutionId,
            i.name AS institutionName,
            xp.xPathSource AS XPathSource,
            MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_score_[0-9_]+' AND rd.question_x_path NOT LIKE '%fup_score_category%' THEN rd.reply_txt END) AS score,
            MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_capacity_building_requirements%' THEN rd.reply_txt END) AS capacityBuilding,
            MAX(CASE WHEN rd.question_x_path SIMILAR TO xp.xPathSource || '%fup_facilitator_comments%' THEN rd.reply_txt END) AS facilitatorComments
        FROM
            replies AS r
            INNER JOIN survey_to_dos AS std ON r.id = std.reply_id
            INNER JOIN reply_details AS rd ON r.id = rd.reply_id
            INNER JOIN public.institutions i on i.id = r.institution_id
            CROSS JOIN unnest(cast(:xPathSources as text[])) AS xp(xPathSource)
        WHERE
            std.status <> '' -- std.status = 'approved'
            AND std.year IN :years
            AND r.institution_id = :institutionId
            AND r.survey_id IN :surveys
            AND rd.question_x_path SIMILAR TO xp.xPathSource || '%'
        GROUP BY r.survey_id, r.institution_id, i.name, xp.xPathSource
        ORDER BY r.institution_id, xp.xPathSource;
        """, nativeQuery = true)
        // #endregion
    List<ScoringMatrixRepliesInstiProjection> findScoringMatrixRepliesByInstitutions(
        @Param("institutionId") Integer institutionId,  
        @Param("years") List<Integer> years,
        @Param("xPathSources") String xPathSources,
        @Param("surveys") List<Long> surveys);



    /*
     * This query is used to get the data from DataCollection Forms
     */
    //#region Query
    @Query(value = """
        WITH sections AS (
            SELECT question AS section, kobo_x_path, survey_id
            FROM questions
            INNER JOIN surveys srv ON questions.survey_id = srv.id
            WHERE kobo_x_path NOT LIKE '%%/%%' -- Select only the questions that do not have '/' in the path, i.e. the roots
                AND (question ~ '^[0-9]+.*$' OR question ~ '^Section [0-9]+.*$')
                AND srv.type = 'data_collection' -- Select only questions from 'Data Analysis and Scoring' surveys
                AND srv.name NOT ILIKE '%test%' -- Exclude test surveys
        ),
        subsections AS (
            SELECT s.section, q.question AS subsection, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN sections s ON q.kobo_x_path LIKE s.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+$' -- Second level (subsection)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_collection'
                AND srv.name NOT ILIKE '%test%'
        ),
        criteria AS (
            SELECT ss.section, ss.subsection, q.question AS criteria, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN subsections ss ON q.kobo_x_path LIKE ss.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+/[^/]+$' -- Third level (criteria)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_collection'
                AND srv.name NOT ILIKE '%test%'
        ),
        recommended_evidence_sources AS (
            SELECT parent_path, MAX(description) AS recommended_evidence
            FROM (
                SELECT kobo_x_path, description, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
                -- to get the parent path of the recommended evidence source, we remove the last part of the path
                FROM questions
                WHERE question = 'Recommended evidence sources'
                AND kobo_x_path ~ '^[^/]+/[^/]+/[^/]+/recommended_evidence_[0-9_]+$'
            ) subquery
            GROUP BY parent_path
        ),
        quantifiable_data AS (
            SELECT parent_path, MAX(description) AS quantifiable_data
            FROM (
                SELECT kobo_x_path, description, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
                -- to get the parent path of the quantifiable data source, we remove the last part of the path
                FROM questions
                WHERE question = 'Quantifiable data'
                AND kobo_x_path ~ '^[^/]+/[^/]+/[^/]+/quantifiable_data_[0-9_]+$'
            ) subquery
            GROUP BY parent_path
        ),
        stakeholders AS (
            SELECT parent_path, MAX(description) AS stakeholders
            FROM (
                SELECT kobo_x_path, description, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
                -- to get the parent path of the stakeholders source, we remove the last part of the path
                FROM questions
                WHERE question = 'Recommended stakeholders for consultation'
                AND kobo_x_path ~ '^[^/]+/[^/]+/[^/]+/stakeholders_[0-9_]+$'
            ) subquery
            GROUP BY parent_path
        ),
        documentation AS (
            SELECT parent_path, MAX(description) AS documentation
            FROM (
                SELECT kobo_x_path, description, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
                -- to get the parent path of the documentation source, we remove the last part of the path
                FROM questions
                WHERE question = 'Recommended Documentation'
                AND kobo_x_path ~ '^[^/]+/[^/]+/[^/]+/documentation_[0-9_]+$'
            ) subquery
            GROUP BY parent_path
        )

        SELECT DISTINCT
            c.kobo_x_path as koboXPath,
            c.section as section,
            c.subsection as subSection,
            c.criteria as criteria,
            c.survey_id as surveyId,
            res.recommended_evidence as recommendedEvidence,
            qd.quantifiable_data as quantifiableData,
            st.stakeholders as recommendedStakeholders,
            doc.documentation as recommendedDocumentation
        FROM criteria c
        LEFT JOIN recommended_evidence_sources res ON res.parent_path = c.kobo_x_path
        LEFT JOIN quantifiable_data qd ON qd.parent_path = c.kobo_x_path
        LEFT JOIN stakeholders st ON st.parent_path = c.kobo_x_path
        LEFT JOIN documentation doc ON doc.parent_path = c.kobo_x_path
        ORDER BY c.kobo_x_path, c.criteria;
        ;""", nativeQuery = true)
    // #endregion
    List<TableReviewTemplateProjection> findReviewTemplateTableRows();


    /*
     * This query is used to get the data from DataCollection Forms
     */
    //#region Query
    @Query(value = """
        WITH sections AS (
            SELECT question AS section, kobo_x_path, survey_id
            FROM questions
            INNER JOIN surveys srv ON questions.survey_id = srv.id
            WHERE kobo_x_path NOT LIKE '%%/%%' -- Select only the questions that do not have '/' in the path, i.e. the roots
                AND (question ~ '^[0-9]+.*$' OR question ~ '^Section [0-9]+.*$')
                AND srv.type = 'data_analysis' -- Select only questions from 'Data Analysis and Scoring' surveys
                AND srv.name NOT ILIKE '%test%' -- Exclude test surveys
        ),
        subsections AS (
            SELECT s.section, q.question AS subsection, q.kobo_x_path, q.survey_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN sections s ON q.kobo_x_path LIKE s.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+$' -- Second level (subsection)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_analysis'
                AND srv.name NOT ILIKE '%test%'
        ),
        criteria AS (
            SELECT ss.section, ss.subsection, q.question AS criteriaQ, q.kobo_x_path, q.survey_id, q.id as question_id
            FROM questions q
            INNER JOIN surveys srv ON q.survey_id = srv.id
            INNER JOIN subsections ss ON q.kobo_x_path LIKE ss.kobo_x_path || '/%%'
            WHERE q.kobo_x_path ~ '^[^/]+/[^/]+/[^/]+$' -- Third level (criteria)
                AND q.question ~ '^[0-9]+.*$'
                AND srv.type = 'data_analysis'
                AND srv.name NOT ILIKE '%test%'
        ),
        score_questions AS (
            SELECT kobo_x_path, questions.id as score_question_id, regexp_replace(kobo_x_path, '/[^/]+$', '') AS parent_path
            FROM questions
            INNER JOIN surveys srv ON survey_id = srv.id
            WHERE question = 'Score'
                AND kobo_x_path ~ '^[^/]+/[^/]+/[^/]+/fup_score_[0-9_]+$'
                AND srv.type = 'data_analysis'
                AND srv.name NOT ILIKE '%test%'
        ),
        fledgling AS (
            SELECT DISTINCT ON (qo.question_id, qo.value)
                qo.question_id,
                qo.value,
                qo.name,
                qo.id
            FROM question_options qo
            WHERE qo.value = '1'
            ORDER BY qo.question_id, qo.value, qo.id DESC -- Take the option with the highest ID if there are duplicates
        ),
        emerging AS (
            SELECT DISTINCT ON (qo.question_id, qo.value)
                qo.question_id,
                qo.value,
                qo.name,
                qo.id
            FROM question_options qo
            WHERE qo.value = '2'
            ORDER BY qo.question_id, qo.value, qo.id DESC -- Take the option with the highest ID if there are duplicates
        ),
        consolidating AS (
            SELECT DISTINCT ON (qo.question_id, qo.value)
                qo.question_id,
                qo.value,
                qo.name,
                qo.id
            FROM question_options qo
            WHERE qo.value = '3'
            ORDER BY qo.question_id, qo.value, qo.id DESC -- Take the option with the highest ID if there are duplicates
        ),
        sustaining AS (
            SELECT DISTINCT ON (qo.question_id, qo.value)
                qo.question_id,
                qo.value,
                qo.name,
                qo.id
            FROM question_options qo
            WHERE qo.value = '4'
            ORDER BY qo.question_id, qo.value, qo.id DESC -- Take the option with the highest ID if there are duplicates
        )

        SELECT DISTINCT
            c.kobo_x_path as koboXPath,
            c.section as section,
            c.subsection as subSection,
            c.criteriaQ as criteria,
            c.survey_id as surveyId,
            fled.name as fledgling,
            emer.name as emerging,
            con.name as consolidating,
            sus.name as sustaining
        FROM criteria c
        LEFT JOIN score_questions sq ON sq.parent_path = c.kobo_x_path
        LEFT JOIN fledgling fled ON fled.question_id = sq.score_question_id
        LEFT JOIN emerging emer ON emer.question_id = sq.score_question_id
        LEFT JOIN consolidating con ON con.question_id = sq.score_question_id
        LEFT JOIN sustaining sus ON sus.question_id = sq.score_question_id
        ORDER BY c.kobo_x_path, c.criteriaQ;

        ;""", nativeQuery = true)
    // #endregion
    List<TableBandingCriteriaProjection> findBandingCriteriaTableRows();
}
