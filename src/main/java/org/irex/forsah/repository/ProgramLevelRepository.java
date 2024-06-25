package org.irex.forsah.repository;

import org.irex.forsah.domain.ProgramLevel;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the ProgramLevel entity.
 */
@SuppressWarnings("unused")
@Repository
public interface ProgramLevelRepository extends JpaRepository<ProgramLevel, Long> {}
