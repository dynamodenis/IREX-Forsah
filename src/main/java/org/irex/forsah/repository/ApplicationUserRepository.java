package org.irex.forsah.repository;

import java.util.Optional;

import org.irex.forsah.domain.ApplicationUser;
import org.irex.forsah.domain.User;
import org.springframework.data.jpa.repository.*;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the ApplicationUser entity.
 */
@Repository
public interface ApplicationUserRepository extends JpaRepository<ApplicationUser, Long> {
    public Optional<ApplicationUser> findOneByInternalUser(User pUser);
    public Optional<ApplicationUser> findOneByToken(String pToken);
}
