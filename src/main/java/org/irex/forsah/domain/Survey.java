package org.irex.forsah.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A Survey.
 */
@Entity
@Table(name = "surveys")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class Survey implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    /**
     * 'IdCode' is the unique identifier of the survey in KoboToolbox
     */
    @Schema(description = "'IdCode' is the unique identifier of the survey in KoboToolbox", required = true)
    @NotNull
    @Column(name = "id_code", nullable = false)
    private String idCode;

    @Column(name = "public_link")
    private String publicLink;

    @Column(name = "name")
    private String name;

    @Column(name = "type")
    private String type;
    
    @Column(name = "activated")
    private boolean activated;
    
    @Column(name = "section_number")
    private Integer sectionNumber;

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "rel_surveys__institution",
        joinColumns = @JoinColumn(name = "surveys_id"),
        inverseJoinColumns = @JoinColumn(name = "institution_id")
    )
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "users", "surveys" }, allowSetters = true)
    private Set<Institution> institutions = new HashSet<>();

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public Survey id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getIdCode() {
        return this.idCode;
    }

    public Survey idCode(String idCode) {
        this.setIdCode(idCode);
        return this;
    }

    public void setIdCode(String idCode) {
        this.idCode = idCode;
    }

    public String getPublicLink() {
        return this.publicLink;
    }

    public Survey publicLink(String publicLink) {
        this.setPublicLink(publicLink);
        return this;
    }

    public void setPublicLink(String publicLink) {
        this.publicLink = publicLink;
    }

    public String getName() {
        return this.name;
    }

    public Survey name(String name) {
        this.setName(name);
        return this;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getType() {
        return this.type;
    }

    public Survey type(String type) {
        this.setType(type);
        return this;
    }

    public void setType(String type) {
        this.type = type;
    }

    public boolean isActivated() {
        return this.activated;
    }

    public Survey activated(boolean activated) {
        this.setActivated(activated);
        return this;
    }

    public void setActivated(boolean activated) {
        this.activated = activated;
    }

    public Integer getSectionNumber() {
        return this.sectionNumber;
    }

    public Survey sectionNumber(Integer sectionNumber) {
        this.setSectionNumber(sectionNumber);
        return this;
    }

    public void setSectionNumber(Integer sectionNumber) {
        this.sectionNumber = sectionNumber;
    }

    public Set<Institution> getInstitutions() {
        return this.institutions;
    }

    public void setInstitutions(Set<Institution> institutions) {
        this.institutions = institutions;
    }

    public Survey institutions(Set<Institution> institutions) {
        this.setInstitutions(institutions);
        return this;
    }

    public Survey addInstitution(Institution institution) {
        this.institutions.add(institution);
        return this;
    }

    public Survey removeInstitution(Institution institution) {
        this.institutions.remove(institution);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Survey)) {
            return false;
        }
        return getId() != null && getId().equals(((Survey) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "Survey{" +
            "id=" + getId() +
            ", idCode='" + getIdCode() + "'" +
            ", publicLink='" + getPublicLink() + "'" +
            ", name='" + getName() + "'" +
            "}";
    }
}
