package org.irex.forsah.repository.projections;

public interface TableReviewTemplateProjection {
    String getKoboXPath();
    void setKoboXPath(String koboXPath);

    String getSection();
    void setSection(String section);

    String getSubSection();
    void setSubSection(String subSection);

    String getCriteria();
    void setCriteria(String criteria);

    Long getSurveyId();
    void setSurveyId(Long surveyId);

    String getRecommendedEvidence();
    void setRecommendedEvidence(String recommendedEvidence);

    String getQuantifiableData();
    void setQuantifiableData(String quantifiableData);

    String getRecommendedStakeholders();
    void setRecommendedStakeholders(String recommendedStakeholders);

    String getRecommendedDocumentation();
    void setRecommendedDocumentation(String recommendedDocumentation);
}