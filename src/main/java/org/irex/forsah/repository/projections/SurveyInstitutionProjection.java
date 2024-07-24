package org.irex.forsah.repository.projections;
/**
 * SurveyInstitutionProjection interface
 * author: drossi
 */

public interface SurveyInstitutionProjection {
    Long getSurveyId();
    void setSurveyId(Long surveyId);

    String getSurveyName();
    void setSurveyName(String surveyName);

    Long getInstitutionId();
    void setInstitutionId(Long institutionId);    
}
