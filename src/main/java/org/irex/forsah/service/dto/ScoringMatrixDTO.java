package org.irex.forsah.service.dto;

import org.irex.forsah.repository.projections.ScoringMatrixProjection;

import java.io.Serializable;

public class ScoringMatrixDTO implements Serializable, ScoringMatrixProjection {

    private String koboXPath;
    private String section;
    private String subSection;
    private String criteria;
    private Long surveyId;
    private String objective;

    // Constructors
    public ScoringMatrixDTO() {
    }

    public ScoringMatrixDTO(String section, String subSection, String criteria, String objective) {
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.objective = objective;
    }

    public ScoringMatrixDTO(String koboXPath, String section, String subSection, String criteria, Long surveyId, String objective) {
        this.koboXPath = koboXPath;
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.surveyId = surveyId;
        this.objective = objective;
    }

    @Override
    public String getKoboXPath() {
        return koboXPath;
    }

    @Override
    public void setKoboXPath(String koboXPath) {
        this.koboXPath = koboXPath;
    }

    @Override
    public String getSection() {
        return section;
    }

    @Override
    public void setSection(String section) {
        this.section = section;
    }

    @Override
    public String getSubSection() {
        return subSection;
    }

    @Override
    public void setSubSection(String subSection) {
        this.subSection = subSection;
    }

    @Override
    public String getCriteria() {
        return criteria;
    }

    @Override
    public void setCriteria(String criteria) {
        this.criteria = criteria;
    }

    @Override
    public Long getSurveyId() {
        return surveyId;
    }

    @Override
    public void setSurveyId(Long surveyId) {
        this.surveyId = surveyId;
    }

    @Override
    public String getObjective() {
        return objective;
    }

    @Override
    public void setObjective(String objective) {
        this.objective = objective;
    }


}
