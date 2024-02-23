package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyAttachment;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the ReplyAttachment entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ReplyAttachmentRepository extends JpaRepository<ReplyAttachment, Long> {}
