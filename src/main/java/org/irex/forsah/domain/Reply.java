package org.irex.forsah.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.HashSet;
import java.util.Set;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A Reply.
 */
@Entity
@Table(name = "replies")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class Reply implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "date", nullable = false)
    private LocalDate date;

    @Column(name = "review_date")
    private LocalDate reviewDate;

    @Column(name = "review_comment")
    private String reviewComment;

    @Column(name = "locator_id")
    private Integer locatorId;

    @Column(name = "kobo_id_response", nullable = false)
    private Long koboIdResponse;

    @Column(name = "kobo_id_str_response")
    private String koboIdStrResponse;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Survey survey;

    // @ManyToOne(fetch = FetchType.LAZY)
    // private User authorUser;

    @ManyToOne(fetch = FetchType.EAGER)
    private User reviewUser;

    @ManyToOne(fetch = FetchType.EAGER)
    private User submitterUser;

    @ManyToOne(fetch = FetchType.EAGER)
    @JsonIgnoreProperties(value = { "users", "surveys" }, allowSetters = true)
    private Institution institution;

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "reply")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "reply", "question" }, allowSetters = true)
    private Set<ReplyDetails> replyDetails = new HashSet<>();

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "reply")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "reply" }, allowSetters = true)
    private Set<ReplyAttachment> replyAttachments = new HashSet<>();

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public Reply id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public LocalDate getDate() {
        return this.date;
    }

    public Reply date(LocalDate date) {
        this.setDate(date);
        return this;
    }

    public void setDate(LocalDate date) {
        this.date = date;
    }

    public LocalDate getReviewDate() {
        return this.reviewDate;
    }

    public Reply reviewDate(LocalDate reviewDate) {
        this.setReviewDate(reviewDate);
        return this;
    }

    public void setReviewDate(LocalDate reviewDate) {
        this.reviewDate = reviewDate;
    }

    public String getReviewComment() {
        return this.reviewComment;
    }

    public Reply reviewComment(String reviewComment) {
        this.setReviewComment(reviewComment);
        return this;
    }

    public void setReviewComment(String reviewComment) {
        this.reviewComment = reviewComment;
    }

    public Integer getLocatorId() {
        return this.locatorId;
    }

    public Reply locatorId(Integer locatorId) {
        this.setLocatorId(locatorId);
        return this;
    }

    public void setLocatorId(Integer locatorId) {
        this.locatorId = locatorId;
    }

    public Long getKoboIdResponse() {
        return this.koboIdResponse;
    }

    public Reply koboIdResponse(Long koboIdResponse) {
        this.setKoboIdResponse(koboIdResponse);
        return this;
    }

    public void setKoboIdResponse(Long koboIdResponse) {
        this.koboIdResponse = koboIdResponse;
    }

    public String getKoboIdStrResponse() {
        return this.koboIdStrResponse;
    }

    public Reply koboIdStrResponse(String koboIdStrResponse) {
        this.setKoboIdStrResponse(koboIdStrResponse);
        return this;
    }

    public void setKoboIdStrResponse(String koboIdStrResponse) {
        this.koboIdStrResponse = koboIdStrResponse;
    }

    public Survey getSurvey() {
        return this.survey;
    }

    public void setSurvey(Survey survey) {
        this.survey = survey;
    }

    public Reply survey(Survey survey) {
        this.setSurvey(survey);
        return this;
    }

    // public User getAuthorUser() {
    //     return this.authorUser;
    // }

    // public void setAuthorUser(User user) {
    //     this.authorUser = user;
    // }

    // public Reply authorUser(User user) {
    //     this.setAuthorUser(user);
    //     return this;
    // }

    public User getReviewUser() {
        return this.reviewUser;
    }

    public void setReviewUser(User user) {
        this.reviewUser = user;
    }

    public Reply reviewUser(User user) {
        this.setReviewUser(user);
        return this;
    }

    public User getSubmitterUser() {
        return this.submitterUser;
    }

    public void setSubmitterUser(User user) {
        this.submitterUser = user;
    }

    public Reply submitterUser(User user) {
        this.setSubmitterUser(user);
        return this;
    }

    public Institution getInstitution() {
        return this.institution;
    }

    public void setInstitution(Institution institution) {
        this.institution = institution;
    }

    public Reply institution(Institution institution) {
        this.setInstitution(institution);
        return this;
    }

    public Set<ReplyDetails> getReplyDetails() {
        return this.replyDetails;
    }

    public void setReplyDetails(Set<ReplyDetails> replyDetails) {
        if (this.replyDetails != null) {
            this.replyDetails.forEach(i -> i.setReply(null));
        }
        if (replyDetails != null) {
            replyDetails.forEach(i -> i.setReply(this));
        }
        this.replyDetails = replyDetails;
    }

    public Reply replyDetails(Set<ReplyDetails> replyDetails) {
        this.setReplyDetails(replyDetails);
        return this;
    }

    public Reply addReplyDetails(ReplyDetails replyDetails) {
        this.replyDetails.add(replyDetails);
        replyDetails.setReply(this);
        return this;
    }

    public Reply removeReplyDetails(ReplyDetails replyDetails) {
        this.replyDetails.remove(replyDetails);
        replyDetails.setReply(null);
        return this;
    }

    public Set<ReplyAttachment> getReplyAttachments() {
        return this.replyAttachments;
    }

    public void setReplyAttachments(Set<ReplyAttachment> replyAttachments) {
        if (this.replyAttachments != null) {
            this.replyAttachments.forEach(i -> i.setReply(null));
        }
        if (replyAttachments != null) {
            replyAttachments.forEach(i -> i.setReply(this));
        }
        this.replyAttachments = replyAttachments;
    }

    public Reply replyAttachments(Set<ReplyAttachment> replyAttachments) {
        this.setReplyAttachments(replyAttachments);
        return this;
    }

    public Reply addReplyAttachment(ReplyAttachment replyAttachment) {
        this.replyAttachments.add(replyAttachment);
        replyAttachment.setReply(this);
        return this;
    }

    public Reply removeReplyAttachment(ReplyAttachment replyAttachment) {
        this.replyAttachments.remove(replyAttachment);
        replyAttachment.setReply(null);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Reply)) {
            return false;
        }
        return getId() != null && getId().equals(((Reply) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "Reply{" +
            "id=" + getId() +
            ", date='" + getDate() + "'" +
            ", reviewDate='" + getReviewDate() + "'" +
            ", reviewComment='" + getReviewComment() + "'" +
            ", locatorId=" + getLocatorId() +
            ", koboIdResponse=" + getKoboIdResponse() +
            "}";
    }
}
