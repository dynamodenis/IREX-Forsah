package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * A DTO representing Structure of forms in Kobo
 */
public class SurveyFromKoboDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String surveyId;

    private String surveyVersion;

    private List<KoboQuestionStructureDTO> questions;

    private String institutionName;

    private String name;

    private String publicLink;

    private String description;

    public SurveyFromKoboDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getSurveyId() { return surveyId; }

    public void setSurveyId(String pSurveyId) { this.surveyId = pSurveyId; }

    public String getSurveyVersion() { return surveyVersion; }

    public void setSurveyVersion(String pSurveyVersion) { this.surveyVersion = pSurveyVersion; }

    public List<KoboQuestionStructureDTO> getQuestions() { return questions; }

    public void setQuestions(List<KoboQuestionStructureDTO> pQuestions) {
        this.questions = pQuestions;
    }

    public void addQuestion (KoboQuestionStructureDTO pQuestion) {
        if (questions == null) questions = new ArrayList<KoboQuestionStructureDTO>();
        questions.add(pQuestion);
    }

    public String getInstitutionName() { return institutionName; }

    public void setInstitutionName(String pInstitutionName) { this.institutionName = pInstitutionName; }

    public String getPublicLink() { return publicLink; }

    public void setPublicLink(String pPublicLink) { this.publicLink = pPublicLink; }

    public String getDescription() { return description; }

    public void setDescription(String pDescription) { this.description = pDescription; }

    public String getName() { return name; }

    public void setName(String pName) { this.name = pName; }
}
