package org.irex.forsah.service.dto;

import java.util.List;

public class ReviewHeaderObjectDTO {
    private String institutionName;
    private String institutionAddress;
    private String institutionRegion;
    private String institutionGovernorate;
    private String institutionContactName;
    private String institutionEmail;
    private String institutionPhone;
    private String institutionMobilePhone;

    private List<ReviewDetailObjectDTO> details;

    public ReviewHeaderObjectDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getInstitutionName() { return institutionName; }

    public void setInstitutionName(String pInstitutionName) { this.institutionName = pInstitutionName; }

    public String getInstitutionAddress() { return institutionAddress; }

    public void setInstitutionAddress(String pInstitutionAddress) { this.institutionAddress = pInstitutionAddress; }

    public String getInstitutionRegion() { return institutionRegion; }

    public void setInstitutionRegion(String pInstitutionRegion) { this.institutionRegion = pInstitutionRegion; }

    public String getInstitutionGovernorate() { return institutionGovernorate; }

    public void setInstitutionGovernorate(String pInstitutionGovernorate) { this.institutionGovernorate = pInstitutionGovernorate; }

    public String getInstitutionContactName() { return institutionContactName; }

    public void setInstitutionContactName(String pInstitutionContactName) { this.institutionContactName = pInstitutionContactName; }

    public String getInstitutionEmail() { return institutionEmail; }

    public void setInstitutionEmail(String pInstitutionEmail) { this.institutionEmail = pInstitutionEmail; }

    public String getInstitutionPhone() { return institutionPhone; }

    public void setInstitutionPhone(String pInstitutionPhone) { this.institutionPhone = pInstitutionPhone; }

    public String getInstitutionMobilePhone() { return institutionMobilePhone; }

    public void setInstitutionMobilePhone(String pInstitutionMobilePhone) { this.institutionMobilePhone = pInstitutionMobilePhone; }

    public List<ReviewDetailObjectDTO> getDetails() { return details; }

    public void setDetails(List<ReviewDetailObjectDTO> pDetails) { this.details = pDetails; }

    
    
}