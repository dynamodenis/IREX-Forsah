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
    @JsonIgnoreProperties(value = { "institutions" }, allowSetters = true)
    private Survey survey;

    @ManyToOne(fetch = FetchType.LAZY)
    private Indicator indicator;

    @OneToMany(fetch = FetchType.EAGER, mappedBy = "question")
    @Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
    @JsonIgnoreProperties(value = { "question" }, allowSetters = true)
    private Set<QuestionOption> questionOptions = new HashSet<>();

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

    public Set<QuestionOption> getQuestionOptions() {
        return this.questionOptions;
    }

    public void setQuestionOptions(Set<QuestionOption> questionOptions) {
        if (this.questionOptions != null) {
            this.questionOptions.forEach(i -> i.setQuestion(null));
        }
        if (questionOptions != null) {
            questionOptions.forEach(i -> i.setQuestion(this));
        }
        this.questionOptions = questionOptions;
    }

    public Question questionOptions(Set<QuestionOption> questionOptions) {
        this.setQuestionOptions(questionOptions);
        return this;
    }

    public Question addQuestionOption(QuestionOption questionOption) {
        this.questionOptions.add(questionOption);
        questionOption.setQuestion(this);
        return this;
    }

    public Question removeQuestionOption(QuestionOption questionOption) {
        this.questionOptions.remove(questionOption);
        questionOption.setQuestion(null);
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
            ", koboXPath='" + getKoboXPath() + "'" +
            ", koboName='" + getKoboName() + "'" +
            "}";
    }
}
