package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Institution;
import org.springframework.data.domain.Page;

public interface InstitutionRepositoryWithBagRelationships {
    Optional<Institution> fetchBagRelationships(Optional<Institution> institution);

    List<Institution> fetchBagRelationships(List<Institution> institutions);

    Page<Institution> fetchBagRelationships(Page<Institution> institutions);

 //   List<Institution> findAllWithEagerRelationshipsByUSer(String username);
}
