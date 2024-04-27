package org.irex.forsah.service.interfaces;

import org.irex.forsah.domain.Institution;
import java.util.List;
import java.util.Optional;

public interface InstitutionService {
    Institution save(Institution institution);
    Optional<Institution> partialUpdate(Institution institution);
    List<Institution> findAll();
    Optional<Institution> findOne(Long id);
    void delete(Long id);
    List<Institution> findAllWithEagerRelationships();
    List<Institution> findAllWithEagerRelationshipsByUser(String username);
}
