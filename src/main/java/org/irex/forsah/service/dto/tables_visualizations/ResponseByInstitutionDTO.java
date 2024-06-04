package org.irex.forsah.service.dto.tables_visualizations;

import java.io.Serializable;

import org.irex.forsah.repository.projections.ScoringMatrixRepliesInstiProjection;

public class ResponseByInstitutionDTO implements Serializable, ScoringMatrixRepliesInstiProjection {
    private Long surveyId;
    private Long institutionId;
    private String institutionName;
    private String xPathSource;
    private Integer score;
    private String capacityBuilding;
    private String facilitatorComments;
    

    // Constructors
    public ResponseByInstitutionDTO() {
    }

    public ResponseByInstitutionDTO(Long institutionId, String institutionName, Integer score, String capacityBuilding, String facilitatorComments) {
        this.institutionId = institutionId;
        this.institutionName = institutionName;
        this.score = score;
        this.capacityBuilding = capacityBuilding;
        this.facilitatorComments = facilitatorComments;
    }

    

    @Override
    public Long getInstitutionId() {
        return institutionId;
    }

    @Override
    public void setInstitutionId(Long id) {
        this.institutionId = id;
    }

    @Override
    public String getInstitutionName() {
        return institutionName;
    }

    @Override
    public void setInstitutionName(String name) {
        this.institutionName = name;
    }

    @Override
    public Integer getScore() {
        return score;
    }

    @Override
    public void setScore(Integer score) {
        this.score = score;
    }

    @Override
    public String getCapacityBuilding() {
        return capacityBuilding;
    }

    @Override
    public void setCapacityBuilding(String capacityBuilding) {
        this.capacityBuilding = capacityBuilding;
    }

    @Override
    public String getFacilitatorComments() {
        return facilitatorComments;
    }

    @Override
    public void setFacilitatorComments(String facilitatorComments) {
        this.facilitatorComments = facilitatorComments;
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
    public String getXPathSource() {
        return xPathSource;
    }

    @Override
    public void setXPathSource(String xPathSource) {
        this.xPathSource = xPathSource;
    }

}
