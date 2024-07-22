package org.irex.forsah.service.dto.tables_visualizations;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

public class ScoringMatrixDTO implements Serializable {
    
    private List<InstitutionsDTO> institutions;
    private List<ScoringMatrixRowDTO> rows;

    // Constructors
    public ScoringMatrixDTO() {
        rows = new ArrayList<ScoringMatrixRowDTO>();
        institutions = new ArrayList<InstitutionsDTO>();
    }

    public ScoringMatrixDTO(List<ScoringMatrixRowDTO> pRows, List<InstitutionsDTO> pInstitutions) {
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

    public List<InstitutionsDTO> getInstitutions() {
        return this.institutions;
    }

    public void setInstitutions(List<InstitutionsDTO> pInstitutions) {
        this.institutions = pInstitutions;
    }

    public void addInstitution(InstitutionsDTO pInstitution) {
        if (this.institutions == null) {
            this.institutions = new ArrayList<InstitutionsDTO>();
        }
        if (!containsInstitution(pInstitution.getId())) {
            this.institutions.add(pInstitution);
        }
    }

    public void addInstitution(Long pId, String pName) {
        if (this.institutions == null) {
            this.institutions = new ArrayList<InstitutionsDTO>();
        }
        if (!containsInstitution(pId)) {
            this.institutions.add(new InstitutionsDTO(pId, pName));
        }        
    }

    private boolean containsInstitution(Long pId) {
        for (InstitutionsDTO inst : this.institutions) {
            if (inst.getId().equals(pId)) {
                return true;
            }
        }
        return false;
    }


}
