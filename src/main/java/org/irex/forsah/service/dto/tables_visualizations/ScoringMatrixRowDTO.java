package org.irex.forsah.service.dto.tables_visualizations;

import org.irex.forsah.repository.projections.ScoringMatrixRowProjection;

import java.io.Serializable;

public class ScoringMatrixRowDTO implements Serializable, ScoringMatrixRowProjection {

    private String koboXPath;
    private String section;
    private String subSection;
    private String criteria;
    private Long surveyId;
    private String objective;

    private Integer score;
    private String capacityBuilding;
    private String facilitatorComments;

    // Constructors
    public ScoringMatrixRowDTO() {
    }

    public ScoringMatrixRowDTO(String section, String subSection, String criteria, String objective) {
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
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

    public Integer getScore() {
        return score;
    }

    public void setScore(Integer score) {
        this.score = score;
    }

    public String getCapacityBuilding() {
        return capacityBuilding;
    }

    public void setCapacityBuilding(String capacityBuilding) {
        this.capacityBuilding = capacityBuilding;
    }

    public String getFacilitatorComments() {
        return facilitatorComments;
    }

    public void setFacilitatorComments(String facilitatorComments) {
        this.facilitatorComments = facilitatorComments;
    }


}
