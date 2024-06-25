package org.irex.forsah.repository;

import org.irex.forsah.domain.AvailableFacilitie;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the AvailableFacilitie entity.
 */
@SuppressWarnings("unused")
@Repository
public interface AvailableFacilitieRepository extends JpaRepository<AvailableFacilitie, Long> {}
