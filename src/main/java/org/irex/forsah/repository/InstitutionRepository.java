package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.repository.projections.InstitutionProjection;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

/**
 * Spring Data JPA repository for the Institution entity.
 *
 * When extending this class, extend InstitutionRepositoryWithBagRelationships too.
 * For more information refer to https://github.com/jhipster/generator-jhipster/issues/17990.
 */
@Repository
public interface InstitutionRepository extends InstitutionRepositoryWithBagRelationships, JpaRepository<Institution, Long> {
    default Optional<Institution> findOneWithEagerRelationships(Long id) {
        return this.fetchBagRelationships(this.findById(id));
    }

    default List<Institution> findAllWithEagerRelationships() {
        return this.fetchBagRelationships(this.findAll());
    }

    default Page<Institution> findAllWithEagerRelationships(Pageable pageable) {
        return this.fetchBagRelationships(this.findAll(pageable));
    }
    
    Optional<Institution> findByName(String name);

    @Query("SELECT ins " +
        "FROM Institution ins " +
        "INNER JOIN ins.users ru " +
        "WHERE ru.id = :userId")
    List<Institution> findByUser(@Param("userId") Long userId);

    @Query("SELECT ins.id as id, ins.name as name, ins.acronym as acronym " +
        "FROM Institution ins " +
        "INNER JOIN ins.users ru " +
        "WHERE ru.id = :userId")
    List<InstitutionProjection> findAllByUser(@Param("userId") Long userId);

    @Query("SELECT ins.id as id, ins.name as name, ins.acronym as acronym " +
        "FROM Institution ins ")
    List<InstitutionProjection> findAllDTO();
}
