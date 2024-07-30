package org.irex.forsah.service.dto;
import java.io.Serializable;

public class SurveyToDoBasicDTO implements Serializable {

    private Long id;
    private String status;
    private String link;
    private Integer locatorId;
    private String comment;
    private Integer year;
    private String surveyName;
    private String surveyType;
    private Integer surveySectionNumber;

    // Constructors
    public SurveyToDoBasicDTO() {
    }    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getLink() {
        return link;
    }

    public void setLink(String link) {
        this.link = link;
    }

    public Integer getLocatorId() {
        return locatorId;
    }

    public void setLocatorId(Integer locatorId) {
        this.locatorId = locatorId;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public Integer getYear() {
        return year;
    }

    public void setYear(Integer year) {
        this.year = year;
    }

    public String getSurveyName() {
        return surveyName;
    }

    public void setSurveyName(String surveyName) {
        this.surveyName = surveyName;
    }

    public String getSurveyType() {
        return surveyType;
    }

    public void setSurveyType(String surveyType) {
        this.surveyType = surveyType;
    }

    public Integer getSurveySectionNumber() {
        return surveySectionNumber;
    }

    public void setSurveySectionNumber(Integer surveySectionNumber) {
        this.surveySectionNumber = surveySectionNumber;
    }

}
