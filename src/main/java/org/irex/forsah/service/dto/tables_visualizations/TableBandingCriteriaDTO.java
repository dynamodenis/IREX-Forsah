package org.irex.forsah.service.dto.tables_visualizations;

import org.irex.forsah.repository.projections.TableBandingCriteriaProjection;
import java.io.Serializable;

public class TableBandingCriteriaDTO implements Serializable, TableBandingCriteriaProjection {

    private String koboXPath;
    private String section;
    private String subSection;
    private String criteria;
    private Long surveyId;
    private String fledgling;
    private String emerging;
    private String consolidating;
    private String sustaining;

    // Constructors
    public TableBandingCriteriaDTO() {
    }

    public TableBandingCriteriaDTO(String section, String subSection, String criteria, 
        String fledgling, String emerging, String consolidating, String sustaining) {
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.fledgling = fledgling;
        this.emerging = emerging;
        this.consolidating = consolidating;
        this.sustaining = sustaining;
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
    public String getFledgling() {
        return fledgling;
    }

    @Override
    public void setFledgling(String fledgling) {
        this.fledgling = fledgling;
    }

    @Override
    public String getEmerging() {
        return emerging;
    }

    @Override
    public void setEmerging(String emerging) {
        this.emerging = emerging;
    }

    @Override
    public String getConsolidating() {
        return consolidating;
    }

    @Override
    public void setConsolidating(String consolidating) {
        this.consolidating = consolidating;
    }

    @Override
    public String getSustaining() {
        return sustaining;
    }

    @Override
    public void setSustaining(String sustaining) {
        this.sustaining = sustaining;
    }

}
