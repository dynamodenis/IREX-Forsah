package org.irex.forsah.service.dto;
import java.io.Serializable;

public class InstitutionMiniDTO implements Serializable {

    private Long id;
    private String name;
    private String acronym;

    // Constructors
    public InstitutionMiniDTO() {
    }

    public InstitutionMiniDTO(Long id, String name) {
        this.id = id;
        this.name = name;
    }

    public InstitutionMiniDTO(Long id, String name, String acronym) {
        this.id = id;
        this.name = name;
        this.acronym = acronym;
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

    public String getAcronym() {
        return acronym;
    }

    public void setAcronym(String acronym) {
        this.acronym = acronym;
    }
}
