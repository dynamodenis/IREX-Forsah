package org.irex.forsah.repository;

import org.irex.forsah.domain.ReplyState;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the ReplyState entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ReplyStateRepository extends JpaRepository<ReplyState, Long> {}
