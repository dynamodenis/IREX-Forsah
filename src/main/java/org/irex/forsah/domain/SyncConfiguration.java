package org.irex.forsah.domain;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.io.Serializable;
import org.hibernate.annotations.Cache;
import org.hibernate.annotations.CacheConcurrencyStrategy;

/**
 * A SyncConfiguration.
 */
@Entity
@Table(name = "sync_configuration")
@Cache(usage = CacheConcurrencyStrategy.READ_WRITE)
@SuppressWarnings("common-java:DuplicatedBlocks")
public class SyncConfiguration implements Serializable {

    private static final long serialVersionUID = 1L;

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "sequenceGenerator")
    @SequenceGenerator(name = "sequenceGenerator")
    @Column(name = "id")
    private Long id;

    @NotNull
    @Column(name = "surveys_sync_status", nullable = false)
    private Boolean surveysSyncStatus;

    @NotNull
    @Column(name = "replies_sync_status", nullable = false)
    private Boolean repliesSyncStatus;



    //#region getters and setters
    public Long getId() {
        return this.id;
    }

    public SyncConfiguration id(Long id) {
        this.setId(id);
        return this;
    }

    public void setId(Long id) {
        this.id = id;
    }
    public Boolean getSurveysSyncStatus() {
        return this.surveysSyncStatus;
    }

    public SyncConfiguration surveysSyncStatus(Boolean surveysSyncStatus) {
        this.setSurveysSyncStatus(surveysSyncStatus);
        return this;
    }

    public void setSurveysSyncStatus(Boolean surveysSyncStatus) {
        this.surveysSyncStatus = surveysSyncStatus;
    }

    public Boolean getRepliesSyncStatus() {
        return this.repliesSyncStatus;
    }

    public SyncConfiguration repliesSyncStatus(Boolean repliesSyncStatus) {
        this.setRepliesSyncStatus(repliesSyncStatus);
        return this;
    }

    public void setRepliesSyncStatus(Boolean repliesSyncStatus) {
        this.repliesSyncStatus = repliesSyncStatus;
    }
    //#endregion

    
}
