package org.irex.forsah.repository;

import java.util.List;
import java.util.Optional;
import org.irex.forsah.domain.Survey;
import org.springframework.data.domain.Page;

public interface SurveyRepositoryWithBagRelationships {
    Optional<Survey> fetchBagRelationships(Optional<Survey> survey);

    List<Survey> fetchBagRelationships(List<Survey> surveys);

    Page<Survey> fetchBagRelationships(Page<Survey> surveys);

    List<Survey> fetchBagRelationships(int pInstitutionId);
}
