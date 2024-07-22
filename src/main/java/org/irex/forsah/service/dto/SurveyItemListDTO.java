package org.irex.forsah.service.dto;
import java.io.Serializable;
import java.util.List;
import org.irex.forsah.service.dto.tables_visualizations.InstitutionsDTO;

public class SurveyItemListDTO implements Serializable {

    private Long id;
    private String name;
    private String type;
    private Integer sectionNumber;
    private boolean activated;
    private List<InstitutionsDTO> institutions;

    // Constructors
    public SurveyItemListDTO() {
    }

    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public Integer getSectionNumber() {
        return sectionNumber;
    }

    public void setSectionNumber(Integer sectionNumber) {
        this.sectionNumber = sectionNumber;
    }

    public boolean isActivated() {
        return activated;
    }

    public void setActivated(boolean activated) {
        this.activated = activated;
    }

    public List<InstitutionsDTO> getInstitutions() {
        return institutions;
    }

    public void setInstitutions(List<InstitutionsDTO> institutions) {
        this.institutions = institutions;
    }
}
