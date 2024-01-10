package org.irex.forsah.repository;

import org.irex.forsah.domain.QuestionPossibleValue;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the QuestionPossibleValue entity.
 */
@SuppressWarnings("unused")
@Repository
public interface QuestionPossibleValueRepository extends JpaRepository<QuestionPossibleValue, Long> {}
