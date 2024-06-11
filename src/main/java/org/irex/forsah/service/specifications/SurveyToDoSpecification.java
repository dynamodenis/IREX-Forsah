package org.irex.forsah.service.specifications;

import org.irex.forsah.domain.SurveyToDo;
import org.irex.forsah.domain.Survey;
import org.springframework.data.jpa.domain.Specification;

import jakarta.persistence.criteria.Join;

public class SurveyToDoSpecification {

    public static Specification<SurveyToDo> hasYear(Integer year) {
        return (root, query, criteriaBuilder) -> 
            year == null ? null : criteriaBuilder.equal(root.get("year"), year);
    }

    public static Specification<SurveyToDo> hasStatus(String status) {
        return (root, query, criteriaBuilder) -> 
            status == null ? null : criteriaBuilder.equal(root.get("status"), status);
    }

    public static Specification<SurveyToDo> hasLocatorId(Integer locatorId) {
        return (root, query, criteriaBuilder) -> 
            locatorId == null ? null : criteriaBuilder.equal(root.get("locatorId"), locatorId);
    }

    public static Specification<SurveyToDo> hasSurveyId(Long surveyId) {
        return (root, query, criteriaBuilder) -> {
            if (surveyId == null) return null;
            Join<SurveyToDo, Survey> surveyJoin = root.join("survey");
            return criteriaBuilder.equal(surveyJoin.get("id"), surveyId);
        };
    }

    public static Specification<SurveyToDo> belongsToInstitution(Long institutionId) {
        return (root, query, criteriaBuilder) -> 
            institutionId == null ? null : criteriaBuilder.equal(root.get("institution").get("id"), institutionId);
    }
}

