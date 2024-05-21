package org.irex.forsah.service.dto;

import org.irex.forsah.domain.Institution;

import java.util.List;

public class ForsahFilter {
    private List<Institution> institutions;

    private List<Integer> years;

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
}
