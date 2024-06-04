package org.irex.forsah.repository.projections;

public interface ScoringMatrixRepliesInstiProjection {
    Long getSurveyId();
    void setSurveyId(Long surveyId);

    Long getInstitutionId();
    void setInstitutionId(Long institutionId);

    String getInstitutionName();
    void setInstitutionName(String institutionName);

    String getXPathSource();
    void setXPathSource(String xPathSource);

    Integer getScore();
    void setScore(Integer score);

    String getCapacityBuilding();
    void setCapacityBuilding(String capacityBuilding);

    String getFacilitatorComments();
    void setFacilitatorComments(String facilitatorComments);
}