package org.irex.forsah.service.dto;

import java.io.Serializable;

public class SurveyInstitutionDTO implements Serializable {

    private Long surveyId;
    private String surveyName;
    private Long institutionId;


    public SurveyInstitutionDTO() {
        // Empty constructor needed for Jackson.
    }

    public Long getSurveyId() {
        return surveyId;
    }

    public void setSurveyId(Long surveyId) {
        this.surveyId = surveyId;
    }

    public String getSurveyName() {
        return surveyName;
    }

    public void setSurveyName(String surveyName) {
        this.surveyName = surveyName;
    }

    public Long getInstitutionId() {
        return institutionId;
    }

    public void setInstitutionId(Long institutionId) {
        this.institutionId = institutionId;
    }
}
