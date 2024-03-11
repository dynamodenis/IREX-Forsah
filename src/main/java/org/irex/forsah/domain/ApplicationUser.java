package org.irex.forsah.domain;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A ApplicationUser.
 */
@Entity
@Table(name = "application_user")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class ApplicationUser implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @Column(name = "token")
    private String token;

    @Column(name = "kobo_validated")
    private Boolean koboValidated;

    @Column(name = "email_validated")
    private Boolean emailValidated;

    @OneToOne(fetch = FetchType.EAGER)
    @JoinColumn(unique = true)
    private User internalUser;

    @OneToMany(mappedBy = "responsibleUser")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    private Set<Institution> institutions = new HashSet<>();

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public ApplicationUser id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getToken() {
        return this.token;
    }

    public ApplicationUser token(String token) {
        this.setToken(token);
        return this;
    }



    public void setToken(String token) {
        this.token = token;
    }

    public Boolean getKoboValidated() {
        return this.koboValidated;
    }

    public ApplicationUser koboValidated(Boolean koboValidated) {
        this.setKoboValidated(koboValidated);
        return this;
    }

    public void setKoboValidated(Boolean koboValidated) {
        this.koboValidated = koboValidated;
    }

    public Boolean getEmailValidated() {
        return this.emailValidated;
    }

    public ApplicationUser emailValidated(Boolean emailValidated) {
        this.setEmailValidated(emailValidated);
        return this;
    }

    public void setEmailValidated(Boolean emailValidated) {
        this.emailValidated = emailValidated;
    }

    public User getInternalUser() {
        return this.internalUser;
    }

    public void setInternalUser(User user) {
        this.internalUser = user;
    }

    public ApplicationUser internalUser(User user) {
        this.setInternalUser(user);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof ApplicationUser)) {
            return false;
        }
        return getId() != null && getId().equals(((ApplicationUser) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    public Set<Institution> getInstitutions() {
        return institutions;
    }

    public void setInstitutions(Set<Institution> institutions) {
        this.institutions = institutions;
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "ApplicationUser{" +
            "id=" + getId() +
            ", token='" + getToken() + "'" +
            ", koboValidated='" + getKoboValidated() + "'" +
            ", emailValidated='" + getEmailValidated() + "'" +
            "}";
    }
}
