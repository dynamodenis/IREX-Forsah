package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * A class used to respond all request with same format
 */
public class SurveyDeleteableResponseDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private Boolean isDeleteable;
    private int reasonCode;
    private List<String> institutions;
    

    public SurveyDeleteableResponseDTO() {
        // Empty constructor needed for Jackson.
        institutions = new ArrayList<>();
    }

    public SurveyDeleteableResponseDTO(Boolean pIsDeleteable) {
        this.isDeleteable = pIsDeleteable;
        institutions = new ArrayList<>();
    }

    public SurveyDeleteableResponseDTO(Boolean pIsDeleteable, int pReasonCode) {
        this.isDeleteable = pIsDeleteable;
        this.reasonCode = pReasonCode;
        institutions = new ArrayList<>();
    }



    public Boolean getIsDeleteable() {
        return isDeleteable;
    }

    public void setIsDeleteable(Boolean pIsError) {
        this.isDeleteable = pIsError;
    }    

    public int getReasonCode() {
        return reasonCode;
    }

    public void setReasonCode(int pReasonCode) {
        this.reasonCode = pReasonCode;
    }

    public List<String> getInstitutions() {
        return institutions;
    }

    public void setInstitutions(List<String> pInstitutions) {
        this.institutions = pInstitutions;
    }

    public void addInstitution(String pInstitution) {
        this.institutions.add(pInstitution);
    }

}
