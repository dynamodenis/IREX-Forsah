package org.irex.forsah.service.dto.tables_visualizations;

import org.irex.forsah.repository.projections.ScoringMatrixRowProjection;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class ScoringMatrixRowDTO implements Serializable, ScoringMatrixRowProjection {

    private String koboXPath;
    private String section;
    private String subSection;
    private String criteria;
    private Long surveyId;
    private String objective;
    private List<ResponseByInstitutionDTO> responses;

    // Constructors
    public ScoringMatrixRowDTO() {
        responses = new ArrayList<ResponseByInstitutionDTO>();
    }

    public ScoringMatrixRowDTO(String section, String subSection, String criteria, String objective) {
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.objective = objective;
        responses = new ArrayList<ResponseByInstitutionDTO>();
    }

    public ScoringMatrixRowDTO(String koboXPath, String section, String subSection, String criteria, Long surveyId, String objective) {
        this.koboXPath = koboXPath;
        this.section = section;
        this.subSection = subSection;
        this.criteria = criteria;
        this.surveyId = surveyId;
        this.objective = objective;
        responses = new ArrayList<ResponseByInstitutionDTO>();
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

    public List<ResponseByInstitutionDTO> getResponses() {
        return responses;
    }

    public void setResponses(List<ResponseByInstitutionDTO> responses) {
        this.responses = responses;
    }

    public void addResponse(ResponseByInstitutionDTO response) {
        if (responses == null) responses = new ArrayList<ResponseByInstitutionDTO>();
        responses.add(response);
    }


}
