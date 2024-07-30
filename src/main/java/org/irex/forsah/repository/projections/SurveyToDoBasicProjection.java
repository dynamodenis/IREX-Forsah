package org.irex.forsah.repository.projections;
/**
 * SurveyToDoBasicProjection interface
 * author: drossi
 */

public interface SurveyToDoBasicProjection {
    Long getId();
    void setd(Long id);

    String getStatus();
    void setStatus(String status);

    String getLink();
    void setLink(String link);

    Integer getLocatorId();
    void setLocatorId(Integer locatorId);

    String getComment();
    void setComment(String comment);

    Integer getYear();
    void setYear(Integer year);

    String getSurveyName();
    void setSurveyName(String surveyName);

    String getSurveyType();
    void setSurveyType(String surveyType);

    Integer getSurveySectionNumber();
    void setSurveySectionNumber(Integer surveySectionNumber);
    
}
