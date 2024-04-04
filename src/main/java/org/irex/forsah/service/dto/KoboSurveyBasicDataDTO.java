package org.irex.forsah.service.dto;

public class KoboSurveyBasicDataDTO {
    private String surveyId;
    private String surveyVersion;
    private String name;
    private Boolean hasDeployment;

    public KoboSurveyBasicDataDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getSurveyId() { return surveyId; }

    public void setSurveyId(String pSurveyId) { this.surveyId = pSurveyId; }

    public String getSurveyVersion() { return surveyVersion; }

    public void setSurveyVersion(String pSurveyVersion) { this.surveyVersion = pSurveyVersion; }

    public String getName() { return name; }

    public void setName(String pName) { this.name = pName; }

    public Boolean getHasDeployment() { return hasDeployment; }

    public void setHasDeployment(Boolean pHasDeployment) { this.hasDeployment = pHasDeployment; }
    
}
