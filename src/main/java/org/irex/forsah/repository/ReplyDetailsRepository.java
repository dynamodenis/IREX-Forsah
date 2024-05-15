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


    @Query(value = """
            select rp.reply_txt, rp.question_x_path, i.name from reply_details as rp
            inner join replies as r on rp.reply_id = r.id
                     inner join institutions as i on r.institution_id = i.id
            WHERE rp.question_x_path ~ 'fup_section_\\d+/fup_section_\\d+_\\d+/fup_score_\\d+_\\d+'
               OR rp.question_x_path ~ 'fup_section_\\d+/fup_section_\\d+_\\d+/calculation'
               ORDER BY i.name, rp.question_x_path""", nativeQuery = true)
    List<Object[]> findScores();
}
