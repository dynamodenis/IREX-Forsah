package org.irex.forsah.service.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import org.irex.forsah.domain.Institution;

import java.io.Serializable;
import java.util.List;

public class ForsahFilter implements Serializable {
    private List<Institution> institutions;
    private List<Integer> years;
    private List<Integer> selectedInstitutions;
    private List<Integer> selectedYears;
    @JsonIgnoreProperties
    private String loginName;


    public List<Institution> getInstitutions() {
        return institutions;
    }

    public void setInstitutions(List<Institution> institutions) {
        this.institutions = institutions;
    }

    public List<Integer> getYears() {
        return years;
    }

    public void setYears(List<Integer> years) {
        this.years = years;
    }

    public String getLoginName() {
        return loginName;
    }

    public void setLoginName(String loginName) {
        this.loginName = loginName;
    }

    public List<Integer> getSelectedInstitutions() {
        return selectedInstitutions;
    }

    public void setSelectedInstitutions(List<Integer> selectedInstitutions) {
        this.selectedInstitutions = selectedInstitutions;
    }

    public List<Integer> getSelectedYears() {
        return selectedYears;
    }

    public void setSelectedYears(List<Integer> selectedYears) {
        this.selectedYears = selectedYears;
    }
}
