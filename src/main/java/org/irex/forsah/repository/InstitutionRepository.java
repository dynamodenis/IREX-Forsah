package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Institution;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Institution entity.
 */
@SuppressWarnings("unused")
@Repository
public interface InstitutionRepository extends JpaRepository<Institution, Long> {
    @Query("select institution from Institution institution where institution.responsibleUser.login = ?#{authentication.name}")
    List<Institution> findByResponsibleUserIsCurrentUser();
    Optional<Institution> findByName(String name);
}
