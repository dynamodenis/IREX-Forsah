package org.irex.forsah.service.dto;

import org.irex.forsah.repository.UserSurveyProjection;

import java.io.Serializable;

public class UserSurveyDTO implements Serializable, UserSurveyProjection {

    private String institutionName;
    private String surveyName;
    private Integer locatorId;
    private String link;
    private String status;
    private String comment;
    private String reviewComment;
    private String surveyKoboIdStr;
    private Long replyKoboId;
    private Long todoId;
    private Integer todoYear;

    //(ins.name, s.name, std.locatorId, std.link, std.status, std.comment)
    public UserSurveyDTO(String institutionName, String surveyName, Integer locatorId, String link, String reviewComment, 
                         String status, String comment, String surveyKoboIdStr, Long replyKoboId, Long todoId, Integer todoYear) {
        this.institutionName = institutionName;
        this.surveyName = surveyName;
        this.locatorId = locatorId;
        this.link = link;
        this.reviewComment = reviewComment;
        this.status = status;
        this.comment = comment;
        this.surveyKoboIdStr = surveyKoboIdStr;
        this.replyKoboId = replyKoboId;
        this.todoId = todoId;
        this.todoYear = todoYear;
    }

    // Constructors
    public UserSurveyDTO() {
    }

    @Override
    public String getInstitutionName() {
        return institutionName;
    }

    @Override
    public void setInstitutionName(String institutionName) {
        this.institutionName = institutionName;
    }

    @Override
    public String getSurveyName() {
        return surveyName;
    }

    @Override
    public void setSurveyName(String surveyName) {
        this.surveyName = surveyName;
    }

    @Override
    public Integer getLocatorId() {
        return locatorId;
    }

    @Override
    public void setLocatorId(Integer locatorId) {
        this.locatorId = locatorId;
    }

    @Override
    public String getLink() {
        return link;
    }

    @Override
    public void setLink(String link) {
        this.link = link;
    }

    @Override
    public String getStatus() {
        return status;
    }

    @Override
    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String getComment() {
        return comment;
    }

    @Override
    public void setComment(String comment) {
        this.comment = comment;
    }

    @Override
    public String getReviewComment() {
        return reviewComment;
    }

    @Override
    public void setReviewComment(String reviewComment) {
        this.reviewComment = reviewComment;
    }

    @Override
    public String getSurveyKoboIdStr() {
        return surveyKoboIdStr;
    }

    @Override
    public void setSurveyKoboIdStr(String surveyKoboIdStr) {
        this.surveyKoboIdStr = surveyKoboIdStr;
    }

    @Override
    public Long getReplyKoboId() {
        return replyKoboId;
    }

    @Override
    public void setReplyKoboId(Long replyKoboId) {
        this.replyKoboId = replyKoboId;
    }

    @Override
    public Integer getTodoYear() {
        return todoYear;
    }

    @Override
    public void setTodoYear(Integer todoYear) {
        this.todoYear = todoYear;
    }

    @Override
    public Long getTodoId() {
        return todoId;
    }

    @Override
    public void setTodoId(Long todoId) {
        this.todoId = todoId;
    }
}
