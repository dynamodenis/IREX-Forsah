package org.irex.forsah.service.dto.tables_visualizations;

import org.irex.forsah.repository.projections.TableReviewTemplateProjection;
import java.io.Serializable;

public class TableReviewTemplateDTO implements Serializable, TableReviewTemplateProjection {

    private String koboXPath;
    private String section;
    private String subSection;
    private String criteria;
    private Long surveyId;
    private String recommendedEvidence;
    private String quantifiableData;
    private String recommendedStakeholders;
    private String recommendedDocumentation;

    // Constructors
    public TableReviewTemplateDTO() {
    }

    public TableReviewTemplateDTO(String section, String subSection, String criteria, 
        String recommendedEvidence, String quantifiableData, String recommendedStakeholders, String recommendedDocumentation) {
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.recommendedEvidence = recommendedEvidence;
        this.quantifiableData = quantifiableData;
        this.recommendedStakeholders = recommendedStakeholders;
        this.recommendedDocumentation = recommendedDocumentation;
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
    public String getRecommendedEvidence() {
        return recommendedEvidence;
    }

    @Override
    public void setRecommendedEvidence(String recommendedEvidence) {
        this.recommendedEvidence = recommendedEvidence;
    }

    @Override
    public String getQuantifiableData() {
        return quantifiableData;
    }

    @Override
    public void setQuantifiableData(String quantifiableData) {
        this.quantifiableData = quantifiableData;
    }

    @Override
    public String getRecommendedStakeholders() {
        return recommendedStakeholders;
    }

    @Override
    public void setRecommendedStakeholders(String recommendedStakeholders) {
        this.recommendedStakeholders = recommendedStakeholders;
    }

    @Override
    public String getRecommendedDocumentation() {
        return recommendedDocumentation;
    }

    @Override
    public void setRecommendedDocumentation(String recommendedDocumentation) {
        this.recommendedDocumentation = recommendedDocumentation;
    }

}
