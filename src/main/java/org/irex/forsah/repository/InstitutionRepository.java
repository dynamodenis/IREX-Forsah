package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Institution;
import org.irex.forsah.repository.projections.InstitutionItemListProjection;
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

    @Query(value =
        """
        SELECT ins.id, ins.name, ins.acronym, ins.logo, ins.comment, reg.name as regionName, gov.name as governorateName
        FROM institutions ins
            INNER JOIN regions reg on ins.region_id = reg.id
            LEFT JOIN governorates gov on ins.governorate_id = gov.id
        """, nativeQuery = true)
    List<InstitutionItemListProjection> findAllToList();

    @Query(value =
        """
        SELECT ins.id, ins.name, ins.acronym, ins.logo, ins.comment, reg.name as regionName, gov.name as governorateName
        FROM institutions ins
            INNER JOIN rel_institutions__user riu on ins.id = riu.institutions_id
            INNER JOIN regions reg on ins.region_id = reg.id
            LEFT JOIN governorates gov on ins.governorate_id = gov.id
        WHERE riu.user_id = :userId
        """, nativeQuery = true)
    List<InstitutionItemListProjection> findAllToListByUser(@Param("userId") Long userId);
}
