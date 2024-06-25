package org.irex.forsah.repository;

import org.irex.forsah.domain.AccreditationBody;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the AccreditationBody entity.
 */
@SuppressWarnings("unused")
@Repository
public interface AccreditationBodyRepository extends JpaRepository<AccreditationBody, Long> {}
