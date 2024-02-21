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
 * A Question.
 */
@Entity
@Table(name = "questions")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class Question implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "question", nullable = false)
    private String question;

    @Column(name = "description")
    private String description;

    @Column(name = "jhi_order")
    private Integer order; //TODO: delete this prop.

    /**
     * 'koboXPath' is the unique identifier of the question in KoboToolbox
     */
    @Schema(description = "'koboXPath' is the unique identifier of the question in KoboToolbox")
    @Column(name = "kobo_x_path")
    private String koboXPath;

    @Column(name = "kobo_name")
    private String koboName;

    @ManyToOne(optional = false)
    @NotNull
    @JsonIgnoreProperties(value = { "institution" }, allowSetters = true)
    private Survey survey;

    @ManyToOne(fetch = FetchType.LAZY)
    private QuestionReplyType questionReplyType; //TODO: delete this prop and class

    @ManyToOne(fetch = FetchType.LAZY)
    private Indicator indicator;

    @OneToMany(fetch = FetchType.LAZY, mappedBy = "question")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "question" }, allowSetters = true)
    private Set<QuestionPossibleValue> possibleValues = new HashSet<>(); //TODO: delete this prop and class.

    // jhipster-needle-entity-add-field - JHipster will add fields here

    public Long getId() {
        return this.id;
    }

    public Question id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getQuestion() {
        return this.question;
    }

    public Question question(String question) {
        this.setQuestion(question);
        return this;
    }

    public void setQuestion(String question) {
        this.question = question;
    }

    public String getDescription() {
        return this.description;
    }

    public Question description(String description) {
        this.setDescription(description);
        return this;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Integer getOrder() {
        return this.order;
    }

    public Question order(Integer order) {
        this.setOrder(order);
        return this;
    }

    public void setOrder(Integer order) {
        this.order = order;
    }

    public String getKoboXPath() {
        return this.koboXPath;
    }

    public Question koboXPath(String koboXPath) {
        this.setKoboXPath(koboXPath);
        return this;
    }

    public void setKoboXPath(String koboXPath) {
        this.koboXPath = koboXPath;
    }

    public String getKoboName() {
        return this.koboName;
    }

    public Question koboName(String koboName) {
        this.setKoboName(koboName);
        return this;
    }

    public void setKoboName(String koboName) {
        this.koboName = koboName;
    }

    public Survey getSurvey() {
        return this.survey;
    }

    public void setSurvey(Survey survey) {
        this.survey = survey;
    }

    public Question survey(Survey survey) {
        this.setSurvey(survey);
        return this;
    }

    public QuestionReplyType getQuestionReplyType() {
        return this.questionReplyType;
    }

    public void setQuestionReplyType(QuestionReplyType questionReplyType) {
        this.questionReplyType = questionReplyType;
    }

    public Question questionReplyType(QuestionReplyType questionReplyType) {
        this.setQuestionReplyType(questionReplyType);
        return this;
    }

    public Indicator getIndicator() {
        return this.indicator;
    }

    public void setIndicator(Indicator indicator) {
        this.indicator = indicator;
    }

    public Question indicator(Indicator indicator) {
        this.setIndicator(indicator);
        return this;
    }

    public Set<QuestionPossibleValue> getPossibleValues() {
        return this.possibleValues;
    }

    public void setPossibleValues(Set<QuestionPossibleValue> questionPossibleValues) {
        if (this.possibleValues != null) {
            this.possibleValues.forEach(i -> i.setQuestion(null));
        }
        if (questionPossibleValues != null) {
            questionPossibleValues.forEach(i -> i.setQuestion(this));
        }
        this.possibleValues = questionPossibleValues;
    }

    public Question possibleValues(Set<QuestionPossibleValue> questionPossibleValues) {
        this.setPossibleValues(questionPossibleValues);
        return this;
    }

    public Question addPossibleValues(QuestionPossibleValue questionPossibleValue) {
        this.possibleValues.add(questionPossibleValue);
        questionPossibleValue.setQuestion(this);
        return this;
    }

    public Question removePossibleValues(QuestionPossibleValue questionPossibleValue) {
        this.possibleValues.remove(questionPossibleValue);
        questionPossibleValue.setQuestion(null);
        return this;
    }

    // jhipster-needle-entity-add-getters-setters - JHipster will add getters and setters here

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof Question)) {
            return false;
        }
        return getId() != null && getId().equals(((Question) o).getId());
    }

    @Override
    public int hashCode() {
        // see https://vladmihalcea.com/how-to-implement-equals-and-hashcode-using-the-jpa-entity-identifier/
        return getClass().hashCode();
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "Question{" +
            "id=" + getId() +
            ", question='" + getQuestion() + "'" +
            ", description='" + getDescription() + "'" +
            ", order=" + getOrder() +
            ", koboXPath='" + getKoboXPath() + "'" +
            ", koboName='" + getKoboName() + "'" +
            "}";
    }
}
