package org.irex.forsah.repository.projections;

public interface TableBandingCriteriaProjection {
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

    String getFledgling();
    void setFledgling(String fledgling);

    String getEmerging();
    void setEmerging(String emerging);

    String getConsolidating();
    void setConsolidating(String consolidating);

    String getSustaining();
    void setSustaining(String sustaining);
}