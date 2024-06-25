package org.irex.forsah.service.dto.tables_visualizations;
import java.io.Serializable;

public class InstitutionsDTO implements Serializable {

    private Long id;
    private String name;

    // Constructors
    public InstitutionsDTO() {
    }

    public InstitutionsDTO(Long id, String name) {
        this.id = id;
        this.name = name;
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
}
