package org.irex.forsah.repository;

import java.util.List;

import org.antlr.v4.runtime.atn.SemanticContext.AND;
import org.irex.forsah.domain.ReplyAttachment;
import org.irex.forsah.repository.projections.ReplyAttachmentProjection;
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

    @Query("SELECT att.fileName AS filename, att.url AS url, q.question AS questionLabel " +
    " FROM ReplyAttachment att " +
    "   JOIN att.reply r " +
    "   JOIN r.survey s " +
    "   JOIN Question q ON s.id = q.survey.id " +
    " WHERE att.reply.id = :replyId " +
    "   AND q.koboXPath = att.questionXPath")
    List<ReplyAttachmentProjection> findAttachmentsByReply(@Param("replyId") Long replyId);
}
