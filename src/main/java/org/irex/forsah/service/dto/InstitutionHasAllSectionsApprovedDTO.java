package org.irex.forsah.service.dto;

import java.io.Serializable;


public class InstitutionHasAllSectionsApprovedDTO implements Serializable {

    private Boolean hasAllSectionsApproved;
    private Long institutionId;
    private int year;
    
    public InstitutionHasAllSectionsApprovedDTO() {
    }

    public InstitutionHasAllSectionsApprovedDTO(Boolean pHasAllSectionsApproved, Long pInstitutionId, int pYear) {
        this.hasAllSectionsApproved = pHasAllSectionsApproved;
        this.institutionId = pInstitutionId;
        this.year = pYear;
    }

    public Boolean getHasAllSectionsApproved() {
        return hasAllSectionsApproved;
    }

    public void setHasAllSectionsApproved(Boolean pHasAllSectionsApproved) {
        this.hasAllSectionsApproved = pHasAllSectionsApproved;
    }

    public Long getInstitutionId() {
        return institutionId;
    }

    public void setInstitutionId(Long pInstitutionId) {
        this.institutionId = pInstitutionId;
    }

    public int getYear() {
        return year;
    }

    public void setYear(int pYear) {
        this.year = pYear;
    }
}
