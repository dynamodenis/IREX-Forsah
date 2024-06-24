package org.irex.forsah.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A Institution.
 */
@Entity
@Table(name = "institutions")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class Institution implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "acronym")
    private String acronym;

    @Column(name = "comment")
    private String comment;

    @Column(name = "logo", columnDefinition = "bytea")
    private byte[] logo;

    @Column(name = "address")
    private String address;

    @Column(name = "other_locations")
    private String otherLocations;

    @Column(name = "focal_point_name")
    private String focalPointName;

    @Column(name = "email")
    private String email;

    @Size(max = 10)
    @Column(name = "mobile_phone", length = 10)
    private String mobilePhone;

    @Size(max = 9)
    @Column(name = "telephone", length = 9)
    private String telephone;

    @Min(value = 1900)
    @Column(name = "year_establishment")
    private Integer yearEstablishment;

    @Column(name = "total_surface_area")
    private Double totalSurfaceArea;

    @Column(name = "number_programs")
    private Integer numberPrograms;

    @Column(name = "number_full_time_students")
    private Integer numberFullTimeStudents;

    @Column(name = "number_part_time_students")
    private Integer numberPartTimeStudents;

    @Column(name = "age_groups")
    private String ageGroups;

    @ManyToOne(fetch = FetchType.EAGER)
    private Region region;

    @ManyToOne(fetch = FetchType.EAGER)
    @JsonIgnoreProperties(value = { "region" }, allowSetters = true)
    private Governorate governorate;

    @ManyToOne(fetch = FetchType.EAGER)
    private AccreditationBody accreditationBody;

    @ManyToOne(fetch = FetchType.EAGER)
    private ProgramLevel programLevel;

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "rel_institutions__user",
        joinColumns = @JoinColumn(name = "institutions_id"),
        inverseJoinColumns = @JoinColumn(name = "user_id")
    )
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    private Set<User> users = new HashSet<>();

    @ManyToMany(fetch = FetchType.LAZY, mappedBy = "institutions")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Set<Survey> surveys = new HashSet<>();

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "rel_institutions__available_facilitie",
        joinColumns = @JoinColumn(name = "institutions_id"),
        inverseJoinColumns = @JoinColumn(name = "available_facilitie_id")
    )
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Set<AvailableFacilitie> availableFacilities = new HashSet<>();

    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(
        name = "rel_institutions__training_program_economic_sector",
        joinColumns = @JoinColumn(name = "institutions_id"),
        inverseJoinColumns = @JoinColumn(name = "training_program_economic_sector_id")
    )
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Set<TrainingProgramEconomicSector> trainingProgramEconomicSectors = new HashSet<>();

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public Institution id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
      return this.name;
    }

    public Institution name(String name) {
        this.setName(name);
        return this;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getAcronym() {
        return acronym;
    }

    public void setAcronym(String acronism) {
        this.acronym = acronism;
    }

    public Institution acronym(String acronism) {
        this.acronym = acronism;
        return this;
    }

    public String getComment() {
        return this.comment;
    }

    public Institution comment(String comment) {
        this.setComment(comment);
        return this;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public byte[] getLogo() {
        return this.logo;
    }

    public Institution logo(byte[] logo) {
        this.setLogo(logo);
        return this;
    }

    public void setLogo(byte[] logo) {
        this.logo = logo;
    }

    public String getAddress() {
        return this.address;
    }

    public Institution address(String address) {
        this.setAddress(address);
        return this;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getOtherLocations() {
        return this.otherLocations;
    }

    public Institution otherLocations(String otherLocations) {
        this.setOtherLocations(otherLocations);
        return this;
    }

    public void setOtherLocations(String otherLocations) {
        this.otherLocations = otherLocations;
    }

    public String getFocalPointName() {
        return this.focalPointName;
    }

    public Institution focalPointName(String focalPointName) {
        this.setFocalPointName(focalPointName);
        return this;
    }

    public void setFocalPointName(String focalPointName) {
        this.focalPointName = focalPointName;
    }

    public String getEmail() {
        return this.email;
    }

    public Institution email(String email) {
        this.setEmail(email);
        return this;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getMobilePhone() {
        return this.mobilePhone;
    }

    public Institution mobilePhone(String mobilePhone) {
        this.setMobilePhone(mobilePhone);
        return this;
    }

    public void setMobilePhone(String mobilePhone) {
        this.mobilePhone = mobilePhone;
    }

    public String getTelephone() {
        return this.telephone;
    }

    public Institution telephone(String telephone) {
        this.setTelephone(telephone);
        return this;
    }

    public void setTelephone(String telephone) {
        this.telephone = telephone;
    }

    public Integer getYearEstablishment() {
        return this.yearEstablishment;
    }

    public Institution yearEstablishment(Integer yearEstablishment) {
        this.setYearEstablishment(yearEstablishment);
        return this;
    }

    public void setYearEstablishment(Integer yearEstablishment) {
        this.yearEstablishment = yearEstablishment;
    }

    public Double getTotalSurfaceArea() {
        return this.totalSurfaceArea;
    }

    public Institution totalSurfaceArea(Double totalSurfaceArea) {
        this.setTotalSurfaceArea(totalSurfaceArea);
        return this;
    }

    public void setTotalSurfaceArea(Double totalSurfaceArea) {
        this.totalSurfaceArea = totalSurfaceArea;
    }

    public Integer getNumberPrograms() {
        return this.numberPrograms;
    }

    public Institution numberPrograms(Integer numberPrograms) {
        this.setNumberPrograms(numberPrograms);
        return this;
    }

    public void setNumberPrograms(Integer numberPrograms) {
        this.numberPrograms = numberPrograms;
    }

    public Integer getNumberFullTimeStudents() {
        return this.numberFullTimeStudents;
    }

    public Institution numberFullTimeStudents(Integer numberFullTimeStudents) {
        this.setNumberFullTimeStudents(numberFullTimeStudents);
        return this;
    }

    public void setNumberFullTimeStudents(Integer numberFullTimeStudents) {
        this.numberFullTimeStudents = numberFullTimeStudents;
    }

    public Integer getNumberPartTimeStudents() {
        return this.numberPartTimeStudents;
    }

    public Institution numberPartTimeStudents(Integer numberPartTimeStudents) {
        this.setNumberPartTimeStudents(numberPartTimeStudents);
        return this;
    }

    public void setNumberPartTimeStudents(Integer numberPartTimeStudents) {
        this.numberPartTimeStudents = numberPartTimeStudents;
    }

    public String getAgeGroups() {
        return this.ageGroups;
    }

    public Institution ageGroups(String ageGroups) {
        this.setAgeGroups(ageGroups);
        return this;
    }

    public void setAgeGroups(String ageGroups) {
        this.ageGroups = ageGroups;
    }

    public Region getRegion() {
        return this.region;
    }

    public void setRegion(Region region) {
        this.region = region;
    }

    public Institution region(Region region) {
        this.setRegion(region);
        return this;
    }

    public Governorate getGovernorate() {
        return this.governorate;
    }

    public void setGovernorate(Governorate governorate) {
        this.governorate = governorate;
    }

    public Institution governorate(Governorate governorate) {
        this.setGovernorate(governorate);
        return this;
    }

    public AccreditationBody getAccreditationBody() {
        return this.accreditationBody;
    }

    public void setAccreditationBody(AccreditationBody accreditationBody) {
        this.accreditationBody = accreditationBody;
    }

    public Institution accreditationBody(AccreditationBody accreditationBody) {
        this.setAccreditationBody(accreditationBody);
        return this;
    }

    public ProgramLevel getProgramLevel() {
        return this.programLevel;
    }

    public void setProgramLevel(ProgramLevel programLevel) {
        this.programLevel = programLevel;
    }

    public Institution programLevel(ProgramLevel programLevel) {
        this.setProgramLevel(programLevel);
        return this;
    }

    public Set<User> getUsers() {
        return this.users;
    }

    public void setUsers(Set<User> users) {
        this.users = users;
    }

    public Institution users(Set<User> users) {
        this.setUsers(users);
        return this;
    }

    public Institution addUser(User user) {
        this.users.add(user);
        return this;
    }

    public Institution removeUser(User user) {
        this.users.remove(user);
        return this;
    }

    public Set<Survey> getSurveys() {
        return this.surveys;
    }

    public void setSurveys(Set<Survey> surveys) {
        if (this.surveys != null) {
            this.surveys.forEach(i -> i.removeInstitution(this));
        }
        if (surveys != null) {
            surveys.forEach(i -> i.addInstitution(this));
        }
        this.surveys = surveys;
    }

    public Institution surveys(Set<Survey> surveys) {
        this.setSurveys(surveys);
        return this;
    }

    public Institution addSurvey(Survey survey) {
        this.surveys.add(survey);
        survey.getInstitutions().add(this);
        return this;
    }

    public Institution removeSurvey(Survey survey) {
        this.surveys.remove(survey);
        survey.getInstitutions().remove(this);
        return this;
    }

    public Set<AvailableFacilitie> getAvailableFacilities() {
        return this.availableFacilities;
    }

    public void setAvailableFacilities(Set<AvailableFacilitie> availableFacilities) {
        this.availableFacilities = availableFacilities;
    }

    public Institution availableFacilities(Set<AvailableFacilitie> availableFacilities) {
        this.setAvailableFacilities(availableFacilities);
        return this;
    }

    public Institution addAvailableFacilitie(AvailableFacilitie availableFacilitie) {
        this.availableFacilities.add(availableFacilitie);
        return this;
    }

    public Institution removeAvailableFacilitie(AvailableFacilitie availableFacilitie) {
        this.availableFacilities.remove(availableFacilitie);
        return this;
    }

    public Set<TrainingProgramEconomicSector> getTrainingProgramEconomicSectors() {
        return this.trainingProgramEconomicSectors;
    }

    public void setTrainingProgramEconomicSectors(Set<TrainingProgramEconomicSector> trainingProgramEconomicSectors) {
        this.trainingProgramEconomicSectors = trainingProgramEconomicSectors;
    }

    public Institution trainingProgramEconomicSectors(Set<TrainingProgramEconomicSector> trainingProgramEconomicSectors) {
        this.setTrainingProgramEconomicSectors(trainingProgramEconomicSectors);
        return this;
    }

    public Institution addTrainingProgramEconomicSector(TrainingProgramEconomicSector trainingProgramEconomicSector) {
        this.trainingProgramEconomicSectors.add(trainingProgramEconomicSector);
        return this;
    }

    public Institution removeTrainingProgramEconomicSector(TrainingProgramEconomicSector trainingProgramEconomicSector) {
        this.trainingProgramEconomicSectors.remove(trainingProgramEconomicSector);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Institution)) {
            return false;
        }
        return getId() != null && getId().equals(((Institution) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "Institution{" +
            "id=" + getId() +
            ", name='" + getName() + "'" +
            ", comment='" + getComment() + "'" +
            ", logo='" + getLogo() + "'" +
            ", address='" + getAddress() + "'" +
            ", otherLocations='" + getOtherLocations() + "'" +
            ", focalPointName='" + getFocalPointName() + "'" +
            ", email='" + getEmail() + "'" +
            ", mobilePhone='" + getMobilePhone() + "'" +
            ", telephone='" + getTelephone() + "'" +
            ", yearEstablishment=" + getYearEstablishment() +
            ", totalSurfaceArea=" + getTotalSurfaceArea() +
            ", numberPrograms=" + getNumberPrograms() +
            ", numberFullTimeStudents=" + getNumberFullTimeStudents() +
            ", numberPartTimeStudents=" + getNumberPartTimeStudents() +
            ", ageGroups='" + getAgeGroups() + "'" +
            "}";
    }
}
