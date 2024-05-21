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

        select distinct rp.reply_txt, rp.question_x_path, i.name
            from reply_details as rp
                     inner join replies as r on rp.reply_id = r.id
                     inner join institutions as i on r.institution_id = i.id
            WHERE rp.question_x_path ~ '.*\\/total_score'
            ORDER BY i.name, rp.question_x_path;""", nativeQuery = true)
    List<Object[]> findAllScores();

    @Query(value =
    """
        select distinct rp.reply_txt, rp.question_x_path, i.name
        from reply_details as rp
            inner join replies as r on rp.reply_id = r.id
            inner join institutions as i on r.institution_id = i.id
            inner join rel_institutions__user as ri on i.id = ri.institutions_id
            WHERE rp.question_x_path ~ '.*\\/total_score' AND ri.user_id = :userId
            ORDER BY i.name, rp.question_x_path;""", nativeQuery = true)
    List<Object[]> findScoresByUser(Long userId);

}
