package org.irex.forsah.service.dto;

import java.io.Serializable;

/**
 * A DTO representing a user, with only the public attributes.
 */
public class KoboQuestionStructureDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String xpath;

    private String name;
    
    private String label;


    public KoboQuestionStructureDTO() {
        // Empty constructor needed for Jackson.
    }

    public KoboQuestionStructureDTO(String pXpath, String pName, String pLabel) {
        this.xpath = pXpath;
        this.name = pName;
        this.label = pLabel;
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
