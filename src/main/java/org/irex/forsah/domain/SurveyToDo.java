package org.irex.forsah.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A SurveyToDo.
 */
@Entity
@Table(name = "survey_to_dos")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class SurveyToDo implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "status", nullable = false)
    private String status;

    @Column(name = "link")
    private String link;

    @NotNull
    @Column(name = "localtor_id", nullable = false)
    private Integer localtorId;

    @Column(name = "comment")
    private String comment;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Survey survey;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(value = { "users", "surveys" }, allowSetters = true)
    private Institution institution;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(
        value = { "survey", "authorUser", "reviewUser", "submitterUser", "institution", "replyDetails", "replyAttachments" },
        allowSetters = true
    )
    private Reply reply;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public SurveyToDo id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getStatus() {
        return this.status;
    }

    public SurveyToDo status(String status) {
        this.setStatus(status);
        return this;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getLink() {
        return this.link;
    }

    public SurveyToDo link(String link) {
        this.setLink(link);
        return this;
    }

    public void setLink(String link) {
        this.link = link;
    }

    public Integer getLocaltorId() {
        return this.localtorId;
    }

    public SurveyToDo localtorId(Integer localtorId) {
        this.setLocaltorId(localtorId);
        return this;
    }

    public void setLocaltorId(Integer localtorId) {
        this.localtorId = localtorId;
    }

    public String getComment() {
        return this.comment;
    }

    public SurveyToDo comment(String comment) {
        this.setComment(comment);
        return this;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public Survey getSurvey() {
        return this.survey;
    }

    public void setSurvey(Survey survey) {
        this.survey = survey;
    }

    public SurveyToDo survey(Survey survey) {
        this.setSurvey(survey);
        return this;
    }

    public Institution getInstitution() {
        return this.institution;
    }

    public void setInstitution(Institution institution) {
        this.institution = institution;
    }

    public SurveyToDo institution(Institution institution) {
        this.setInstitution(institution);
        return this;
    }

    public Reply getReply() {
        return this.reply;
    }

    public void setReply(Reply reply) {
        this.reply = reply;
    }

    public SurveyToDo reply(Reply reply) {
        this.setReply(reply);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof SurveyToDo)) {
            return false;
        }
        return getId() != null && getId().equals(((SurveyToDo) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "SurveyToDo{" +
            "id=" + getId() +
            ", status='" + getStatus() + "'" +
            ", link='" + getLink() + "'" +
            ", localtorId=" + getLocaltorId() +
            ", comment='" + getComment() + "'" +
            "}";
    }
}
