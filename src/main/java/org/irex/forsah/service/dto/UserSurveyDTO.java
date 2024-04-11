package org.irex.forsah.service.dto;

import java.io.Serializable;

public class UserSurveyDTO implements Serializable {

    private String institutionName;
    private String surveyName;
    private Integer locatorId;
    private String link;
    private String status;
    private String comment;

    //(ins.name, s.name, std.locatorId, std.link, std.status, std.comment)
    public UserSurveyDTO(String institutionName, String surveyName, Integer locatorId, String link,
                         String status, String comment) {
        this.institutionName = institutionName;
        this.surveyName = surveyName;
        this.locatorId = locatorId;
        this.link = link;
        this.status = status;
        this.comment = comment;
    }

    // Constructors
    public UserSurveyDTO() {
    }

    public String getInstitutionName() {
        return institutionName;
    }

    public void setInstitutionName(String institutionName) {
        this.institutionName = institutionName;
    }

    public String getSurveyName() {
        return surveyName;
    }

    public void setSurveyName(String surveyName) {
        this.surveyName = surveyName;
    }

    public Integer getLocatorId() {
        return locatorId;
    }

    public void setLocatorId(Integer locatorId) {
        this.locatorId = locatorId;
    }

    public String getLink() {
        return link;
    }

    public void setLink(String link) {
        this.link = link;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }
}
