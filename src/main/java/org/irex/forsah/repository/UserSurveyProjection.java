package org.irex.forsah.repository;
/**
 * UserSurvey interface
 * author: ddimunzio
 */

public interface UserSurveyProjection {
    String getInstitutionName();

    void setInstitutionName(String institutionName);

    String getSurveyName();

    void setSurveyName(String surveyName);

    Integer getLocatorId();

    void setLocatorId(Integer locatorId);

    String getLink();

    void setLink(String link);

    String getStatus();

    void setStatus(String status);

    String getComment();

    void setComment(String comment);

    String getReviewComment();

    void setReviewComment(String reviewComment);

    String getSurveyKoboIdStr();

    void setSurveyKoboIdStr(String surveyKoboIdStr);

    Long getReplyKoboId();

    void setReplyKoboId(Long replyKoboId);

    Integer getTodoYear();

    void setTodoYear(Integer todoYear);

    Long getTodoId();

    void setTodoId(Long todoId);
}
