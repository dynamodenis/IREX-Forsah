package org.irex.forsah.repository;

import org.irex.forsah.domain.QuestionReplyType;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the QuestionReplyType entity.
 */
@SuppressWarnings("unused")
@Repository
public interface QuestionReplyTypeRepository extends JpaRepository<QuestionReplyType, Long> {}
