package org.irex.forsah.service.dto.tables_visualizations;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

import org.irex.forsah.service.dto.InstitutionDTO;

public class ScoringMatrixDTO implements Serializable {
    
    private List<InstitutionDTO> institutions;
    private List<ScoringMatrixRowDTO> rows;

    // Constructors
    public ScoringMatrixDTO() {
        rows = new ArrayList<ScoringMatrixRowDTO>();
        institutions = new ArrayList<InstitutionDTO>();
    }

    public ScoringMatrixDTO(List<ScoringMatrixRowDTO> pRows, List<InstitutionDTO> pInstitutions) {
        this.rows = pRows;
        this.institutions = pInstitutions;
    }

    public List<ScoringMatrixRowDTO> getRows() {
        return this.rows;
    }

    public void addRow(ScoringMatrixRowDTO pRow) {
        rows.add(pRow);
    }

    public void setRows(List<ScoringMatrixRowDTO> pRows) {
        this.rows = pRows;
    }

    public List<InstitutionDTO> getInstitutions() {
        return this.institutions;
    }

    public void setInstitutions(List<InstitutionDTO> pInstitutions) {
        this.institutions = pInstitutions;
    }

    public void addInstitution(InstitutionDTO pInstitution) {
        if (this.institutions == null) {
            this.institutions = new ArrayList<InstitutionDTO>();
        }
        if (!containsInstitution(pInstitution.getId())) {
            this.institutions.add(pInstitution);
        }
    }

    public void addInstitution(Long pId, String pName) {
        if (this.institutions == null) {
            this.institutions = new ArrayList<InstitutionDTO>();
        }
        if (!containsInstitution(pId)) {
            this.institutions.add(new InstitutionDTO(pId, pName));
        }        
    }

    private boolean containsInstitution(Long pId) {
        for (InstitutionDTO inst : this.institutions) {
            if (inst.getId().equals(pId)) {
                return true;
            }
        }
        return false;
    }


}
