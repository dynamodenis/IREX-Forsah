package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyDetails;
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
        WHERE rp.question_x_path ~ '.*\\/total_score'  AND i.id IN :institutions AND sto.year IN :years
        GROUP BY i.name, root_path
        ORDER BY i.name, root_path;
       \s""", nativeQuery = true)
    List<Object[]> findBarChartScores(@Param("institutions") List<Integer> institutions, @Param("years") List<Integer> years);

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

}
