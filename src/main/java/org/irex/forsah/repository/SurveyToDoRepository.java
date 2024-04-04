package org.irex.forsah.repository;

import org.irex.forsah.domain.SurveyToDo;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the SurveyToDo entity.
 */
@SuppressWarnings("unused")
@Repository
public interface SurveyToDoRepository extends JpaRepository<SurveyToDo, Long> {}
