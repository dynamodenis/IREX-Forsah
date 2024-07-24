package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;


public class InstitutionDeleteableResponseDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private Boolean isDeleteable;
    private int reasonCode;
    private Long repliesCount;
    private Long surveysToDoCount;
    private List<String> users;
    private List<String> surveys;
    

    public InstitutionDeleteableResponseDTO() {
        users = new ArrayList<>();
        surveys = new ArrayList<>();
        repliesCount = 0L;
        surveysToDoCount = 0L;
    }

    public InstitutionDeleteableResponseDTO(Boolean pIsDeleteable) {
        this.isDeleteable = pIsDeleteable;
        users = new ArrayList<>();
        surveys = new ArrayList<>();
        repliesCount = 0L;
        surveysToDoCount = 0L;
    }

    public InstitutionDeleteableResponseDTO(Boolean pIsDeleteable, int pReasonCode) {
        this.isDeleteable = pIsDeleteable;
        this.reasonCode = pReasonCode;
        users = new ArrayList<>();
        surveys = new ArrayList<>();
        repliesCount = 0L;
        surveysToDoCount = 0L;
    }



    public Boolean getIsDeleteable() {
        return isDeleteable;
    }

    public void setIsDeleteable(Boolean pIsError) {
        this.isDeleteable = pIsError;
    }    

    public int getReasonCode() {
        return reasonCode;
    }

    public void setReasonCode(int pReasonCode) {
        this.reasonCode = pReasonCode;
    }

    public List<String> getUsers() {
        return users;
    }

    public void setUsers(List<String> pInstitutions) {
        this.users = pInstitutions;
    }

    public void addUser(String pUserNames) {
        this.users.add(pUserNames);
    }

    public List<String> getSurveys() {
        return surveys;
    }

    public void setSurveys(List<String> pSurveys) {
        this.surveys = pSurveys;
    }

    public void addSurvey(String pSurveyName) {
        this.surveys.add(pSurveyName);
    }

    public Long getRepliesCount() {
        return repliesCount;
    }

    public void setRepliesCount(Long pRepliesCount) {
        this.repliesCount = pRepliesCount;
    }

    public Long getSurveysToDoCount() {
        return surveysToDoCount;
    }

    public void setSurveysToDoCount(Long pSurveysToDoCount) {
        this.surveysToDoCount = pSurveysToDoCount;
    }

}
