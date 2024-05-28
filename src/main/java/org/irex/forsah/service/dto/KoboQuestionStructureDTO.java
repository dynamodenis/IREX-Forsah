package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * A DTO representing a question structure of Kobo
 */
public class KoboQuestionStructureDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String xpath;

    private String name;

    private String label;

    private String description;

    private List<KoboQuestionChoiceDTO> choices;


    public KoboQuestionStructureDTO() {
        // Empty constructor needed for Jackson.
        choices = new ArrayList<KoboQuestionChoiceDTO>();
    }

    public KoboQuestionStructureDTO(String pXpath, String pName, String pLabel, String pDescription) {
        this.xpath = pXpath;
        this.name = pName;
        this.label = pLabel;
        this.description = pDescription;
        this.choices = new ArrayList<KoboQuestionChoiceDTO>();
    }

    public KoboQuestionStructureDTO(String pXpath, String pName, String pLabel) {
        this.xpath = pXpath;
        this.name = pName;
        this.label = pLabel;
        this.choices = new ArrayList<KoboQuestionChoiceDTO>();
    }



    public String getXpath() {
        return xpath;
    }

    public void setXpath(String pXpath) {
        this.xpath = pXpath;
    }

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        this.name = pName;
    }

    public String getLabel() {
        return label;
    }

    public void setLabel(String pLabel) {
        this.label = pLabel;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String pDescription) {
        this.description = pDescription;
    }

    public List<KoboQuestionChoiceDTO> getChoices() {
        return choices;
    }

    public void setChoices(List<KoboQuestionChoiceDTO> pChoices) {
        this.choices = pChoices;
    }

    public void addChoice(KoboQuestionChoiceDTO pChoice) {
        this.choices.add(pChoice);
    }

    public void addChoice(String pName, String pValue) {
        this.choices.add(new KoboQuestionChoiceDTO(pName, pValue));
    }




    // prettier-ignore
    @Override
    public String toString() {
        return "KoboQuestionStructureDTO{" +
            "name='" + getName() + "'" +
            ", label='" + getLabel() + "'" +
            ", xpath='" + getXpath() + "'" +
            "}";
    }
}
