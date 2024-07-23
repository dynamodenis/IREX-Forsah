package org.irex.forsah.service.dto;
import java.io.Serializable;
import java.util.List;

public class SurveyDTO implements Serializable {

    private Long id;
    private String idCode;
    private String name;
    private String type;
    private String publicLink;
    private Integer sectionNumber;
    private boolean activated;
    private List<InstitutionMiniDTO> institutions;

    // Constructors
    public SurveyDTO() {
    }    

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getIdCode() {
        return idCode;
    }

    public void setIdCode(String idCode) {
        this.idCode = idCode;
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

    public String getPublicLink() {
        return publicLink;
    }

    public void setPublicLink(String publicLink) {
        this.publicLink = publicLink;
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

    public List<InstitutionMiniDTO> getInstitutions() {
        return institutions;
    }

    public void setInstitutions(List<InstitutionMiniDTO> institutions) {
        this.institutions = institutions;
    }

    public void addInstitution(InstitutionMiniDTO institution) {
        this.institutions.add(institution);
    }
}
