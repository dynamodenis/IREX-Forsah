package org.irex.forsah.service.dto;

import java.io.Serializable;

/**
 * A DTO representing a question's choices of Kobo
 */
public class KoboQuestionChoiceDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String name;
    
    private String value;


    public KoboQuestionChoiceDTO() {
        // Empty constructor needed for Jackson.
    }

    public KoboQuestionChoiceDTO(String pName, String pValue) {
        this.name = pName;
        this.value = pValue;
    }

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        this.name = pName;
    }

    public String getValue() {
        return value;
    }

    public void setValue(String pValue) {
        this.value = pValue;
    }

   


    // prettier-ignore
    @Override
    public String toString() {
        return "KoboQuestionStructureDTO{" +
            "name='" + getName() + "'" +
            ", value='" + getValue() + "'" +
            "}";
    }
}
