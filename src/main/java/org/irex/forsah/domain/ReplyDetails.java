package org.irex.forsah.domain;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import jakarta.persistence.*;
import java.io.Serializable;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A ReplyDetails.
 */
@Entity
@Table(name = "reply_details")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class ReplyDetails implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @Column(name = "reply_txt")
    private String replyTxt;

    @Column(name = "question_x_path")
    private String questionXPath;

    @ManyToOne(fetch = FetchType.LAZY)
    @JsonIgnoreProperties(
        value = { "survey", "authorUser", "reviewUser", "submitterUser", "institution", "replyDetails", "replyAttachments" },
        allowSetters = true
    )
    private Reply reply;

    @ManyToOne(fetch = FetchType.EAGER)
    @JsonIgnoreProperties(value = { "survey", "indicator", "questionOptions" }, allowSetters = true)
    private Question question;

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public ReplyDetails id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getReplyTxt() {
        return this.replyTxt;
    }

    public ReplyDetails replyTxt(String replyTxt) {
        this.setReplyTxt(replyTxt);
        return this;
    }

    public void setReplyTxt(String replyTxt) {
        this.replyTxt = replyTxt;
    }

    public String getQuestionXPath() {
        return this.questionXPath;
    }

    public ReplyDetails questionXPath(String questionXPath) {
        this.setQuestionXPath(questionXPath);
        return this;
    }

    public void setQuestionXPath(String questionXPath) {
        this.questionXPath = questionXPath;
    }

    public Reply getReply() {
        return this.reply;
    }

    public void setReply(Reply reply) {
        this.reply = reply;
    }

    public ReplyDetails reply(Reply reply) {
        this.setReply(reply);
        return this;
    }

    public Question getQuestion() {
        return this.question;
    }

    public void setQuestion(Question question) {
        this.question = question;
    }

    public ReplyDetails question(Question question) {
        this.setQuestion(question);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof ReplyDetails)) {
            return false;
        }
        return getId() != null && getId().equals(((ReplyDetails) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "ReplyDetails{" +
            "id=" + getId() +
            ", replyTxt='" + getReplyTxt() + "'" +
            ", questionXPath='" + getQuestionXPath() + "'" +
            "}";
    }
}
