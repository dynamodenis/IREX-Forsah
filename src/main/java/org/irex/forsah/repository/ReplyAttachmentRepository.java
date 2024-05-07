package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyAttachment;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import jakarta.transaction.Transactional;

/**
 * Spring Data JPA repository for the ReplyAttachment entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ReplyAttachmentRepository extends JpaRepository<ReplyAttachment, Long> {

    @Modifying
    @Transactional
    @Query("DELETE FROM ReplyAttachment ra WHERE ra.reply.id = :replyId")
    void deleteByReplyId(@Param("replyId") Long replyId);
}
