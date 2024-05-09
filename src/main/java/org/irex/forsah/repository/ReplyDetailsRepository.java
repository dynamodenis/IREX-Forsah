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


    @Query(value = "WITH numbered_rows AS (\n" +
        "    SELECT rp.reply_txt, q.kobo_x_path as path, s.name, i.name as institution,\n" +
        "           ROW_NUMBER() OVER(PARTITION BY q.kobo_x_path ORDER BY rp.reply_txt) as row_num\n" +
        "    FROM reply_details as rp\n" +
        "             INNER JOIN questions as q ON rp.question_id = q.id\n" +
        "             INNER JOIN surveys s ON q.survey_id = s.id\n" +
        "             INNER JOIN survey_to_dos as std ON s.id = std.survey_id\n" +
        "             INNER JOIN institutions as i ON std.institution_id = i.id\n" +
        "    WHERE question_x_path LIKE 'fup_section_%/fup_section_%/fup_section_%/fup_score_%'\n" +
        ")\n" +
        "SELECT reply_txt, path, name, institution\n" +
        "FROM numbered_rows\n" +
        "WHERE row_num = 1;", nativeQuery = true)
    List<Object[]> findScores();
}
