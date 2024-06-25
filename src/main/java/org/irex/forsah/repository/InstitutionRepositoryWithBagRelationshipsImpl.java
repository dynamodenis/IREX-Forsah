package org.irex.forsah.repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Optional;
import java.util.stream.IntStream;
import org.irex.forsah.domain.Institution;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;

/**
 * Utility repository to load bag relationships based on https://vladmihalcea.com/hibernate-multiplebagfetchexception/
 */
public class InstitutionRepositoryWithBagRelationshipsImpl implements InstitutionRepositoryWithBagRelationships {

    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public Optional<Institution> fetchBagRelationships(Optional<Institution> institution) {
        return institution.map(this::fetchUsers).map(this::fetchAvailableFacilities).map(this::fetchTrainingProgramEconomicSectors);
    }

    @Override
    public Page<Institution> fetchBagRelationships(Page<Institution> institutions) {
        return new PageImpl<>(
            fetchBagRelationships(institutions.getContent()),
            institutions.getPageable(),
            institutions.getTotalElements()
        );
    }

    @Override
    public List<Institution> fetchBagRelationships(List<Institution> institutions) {
        return Optional
            .of(institutions)
            .map(this::fetchUsers)
            .map(this::fetchAvailableFacilities)
            .map(this::fetchTrainingProgramEconomicSectors)
            .orElse(Collections.emptyList());
    }

    Institution fetchUsers(Institution result) {
        return entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.users where institution.id = :id",
                Institution.class
            )
            .setParameter("id", result.getId())
            .getSingleResult();
    }

    List<Institution> fetchUsers(List<Institution> institutions) {
        HashMap<Object, Integer> order = new HashMap<>();
        IntStream.range(0, institutions.size()).forEach(index -> order.put(institutions.get(index).getId(), index));
        List<Institution> result = entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.users where institution in :institutions",
                Institution.class
            )
            .setParameter("institutions", institutions)
            .getResultList();
        Collections.sort(result, (o1, o2) -> Integer.compare(order.get(o1.getId()), order.get(o2.getId())));
        return result;
    }

    Institution fetchAvailableFacilities(Institution result) {
        return entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.availableFacilities where institution.id = :id",
                Institution.class
            )
            .setParameter("id", result.getId())
            .getSingleResult();
    }

    List<Institution> fetchAvailableFacilities(List<Institution> institutions) {
        HashMap<Object, Integer> order = new HashMap<>();
        IntStream.range(0, institutions.size()).forEach(index -> order.put(institutions.get(index).getId(), index));
        List<Institution> result = entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.availableFacilities where institution in :institutions",
                Institution.class
            )
            .setParameter("institutions", institutions)
            .getResultList();
        Collections.sort(result, (o1, o2) -> Integer.compare(order.get(o1.getId()), order.get(o2.getId())));
        return result;
    }

    Institution fetchTrainingProgramEconomicSectors(Institution result) {
        return entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.trainingProgramEconomicSectors where institution.id = :id",
                Institution.class
            )
            .setParameter("id", result.getId())
            .getSingleResult();
    }

    List<Institution> fetchTrainingProgramEconomicSectors(List<Institution> institutions) {
        HashMap<Object, Integer> order = new HashMap<>();
        IntStream.range(0, institutions.size()).forEach(index -> order.put(institutions.get(index).getId(), index));
        List<Institution> result = entityManager
            .createQuery(
                "select institution from Institution institution left join fetch institution.trainingProgramEconomicSectors where institution in :institutions",
                Institution.class
            )
            .setParameter("institutions", institutions)
            .getResultList();
        Collections.sort(result, (o1, o2) -> Integer.compare(order.get(o1.getId()), order.get(o2.getId())));
        return result;
    }
}
