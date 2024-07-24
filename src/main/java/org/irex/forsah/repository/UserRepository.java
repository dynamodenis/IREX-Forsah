package org.irex.forsah.repository;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.User;
import org.irex.forsah.repository.projections.UserInstitutionProjection;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.domain.*;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.irex.forsah.domain.Authority;
import java.util.Set;

/**
 * Spring Data JPA repository for the {@link User} entity.
 */
@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    String USERS_BY_LOGIN_CACHE = "usersByLogin";

    String USERS_BY_EMAIL_CACHE = "usersByEmail";
    Optional<User> findOneByActivationKey(String activationKey);
    List<User> findAllByActivatedIsFalseAndActivationKeyIsNotNullAndCreatedDateBefore(Instant dateTime);
    Optional<User> findOneByResetKey(String resetKey);

    @EntityGraph(attributePaths = "authorities")
    Optional<User> findOneByEmailIgnoreCase(String email);
    Optional<User> findOneByLogin(String login);

    @EntityGraph(attributePaths = "authorities")
    @Cacheable(cacheNames = USERS_BY_LOGIN_CACHE)
    Optional<User> findOneWithAuthoritiesByLogin(String login);

    @EntityGraph(attributePaths = "authorities")
    @Cacheable(cacheNames = USERS_BY_EMAIL_CACHE)
    Optional<User> findOneWithAuthoritiesByEmailIgnoreCase(String email);

    Page<User> findAllByIdNotNullAndActivatedIsTrue(Pageable pageable);

    @Query("SELECT u "+
            " FROM User u " +
            " JOIN u.authorities auth " + 
            " WHERE auth IN :authorities")
    Page<User> findByAuthorities(Pageable pageable, Set<Authority> authorities);

    
    @Query(value =
        """
        SELECT usr.id, usr.login, usr.first_name as firstName, usr.last_name as lastName, usr.email, riu.institutions_id as institutionId
        FROM  jhi_user usr
            INNER JOIN rel_institutions__user riu on usr.id = riu.user_id
        WHERE riu.institutions_id = :institutionId
        """, nativeQuery = true)
    List<UserInstitutionProjection> findAllByInstitution(@Param("institutionId") Long institutionId); 
    
}
