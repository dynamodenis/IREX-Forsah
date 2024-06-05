package org.irex.forsah.service.dto;

import java.util.List;

public class ReviewDetailObjectDTO {
    
    // SurveyToDo
    private Long todoId;
    private Integer locatorId;
    private Integer year;
    private String todoStatus;
    private Long todoSurveyId;
    private Long todoReplyId;
    private String todoComment;

    // Survey
    private String surveyName;
    private String surveyKoboId;
    private String surveyType;

    // Reply
    private Long replyKoboId;
    private String replySubmmitter;
    private String replyDate;
    private String replyTmpLink;
    private String replyReviewComment;

    // DataCollection survey linked
    private String dataCollection_SurveyKoboId;
    private Long dataCollection_ReplyKoboId;
    private String dataCollection_SurveyName;


    private List<ReviewDetailAttachmentGroupDTO> attachments;


    public ReviewDetailObjectDTO() {
        // Empty constructor needed for Jackson.
        replyTmpLink = "";
    }

    public Long getTodoId() { return todoId; }

    public void setTodoId(Long pTodoId) { this.todoId = pTodoId; }

    public Integer getLocatorId() { return locatorId; }

    public void setLocatorId(Integer pLocatorId) { this.locatorId = pLocatorId; }

    public Integer getYear() { return year; }

    public void setYear(Integer pYear) { this.year = pYear; }

    public String getTodoStatus() { return todoStatus; }

    public void setTodoStatus(String pTodoStatus) { this.todoStatus = pTodoStatus; }

    public Long getTodoSurveyId() { return todoSurveyId; }

    public void setTodoSurveyId(Long pTodoSurveyId) { this.todoSurveyId = pTodoSurveyId; }

    public Long getTodoReplyId() { return todoReplyId; }

    public void setTodoReplyId(Long pTodoReplyId) { this.todoReplyId = pTodoReplyId; }

    public String getTodoComment() { return todoComment; }

    public void setTodoComment(String pTodoComment) { this.todoComment = pTodoComment; }

    public String getSurveyName() { return surveyName; }

    public void setSurveyName(String pSurveyName) { this.surveyName = pSurveyName; }

    public String getSurveyKoboId() { return surveyKoboId; }

    public void setSurveyKoboId(String pSurveyKoboId) { this.surveyKoboId = pSurveyKoboId; }

    public String getSurveyType() { return surveyType; }

    public void setSurveyType(String pSurveyType) { this.surveyType = pSurveyType; }

    public Long getReplyKoboId() { return replyKoboId; }

    public void setReplyKoboId(Long pReplyKoboId) { this.replyKoboId = pReplyKoboId; }

    public String getReplySubmmitter() { return replySubmmitter; }

    public void setReplySubmmitter(String pReplySubmmitter) { this.replySubmmitter = pReplySubmmitter; }

    public String getReplyDate() { return replyDate; }

    public void setReplyDate(String pReplyDate) { this.replyDate = pReplyDate; }

    public String getReplyTmpLink() { return replyTmpLink; }

    public void setReplyTmpLink(String pReplyTmpLink) { this.replyTmpLink = pReplyTmpLink; }

    public String getReplyReviewComment() { return replyReviewComment; }

    public void setReplyReviewComment(String pReplyReviewComment) { this.replyReviewComment = pReplyReviewComment; }

    public String getDataCollection_SurveyKoboId() { return dataCollection_SurveyKoboId; }

    public void setDataCollection_SurveyKoboId(String pDataCollection_SurveyKoboId) { this.dataCollection_SurveyKoboId = pDataCollection_SurveyKoboId; }

    public Long getDataCollection_ReplyKoboId() { return dataCollection_ReplyKoboId; }

    public void setDataCollection_ReplyKoboId(Long pDataCollection_ReplyKoboId) { this.dataCollection_ReplyKoboId = pDataCollection_ReplyKoboId; }

    public String getDataCollection_SurveyName() { return dataCollection_SurveyName; }

    public void setDataCollection_SurveyName(String pDataCollection_SurveyName) { this.dataCollection_SurveyName = pDataCollection_SurveyName; }

    public List<ReviewDetailAttachmentGroupDTO> getAttachments() { return attachments; }

    public void setAttachments(List<ReviewDetailAttachmentGroupDTO> pAttachments) { this.attachments = pAttachments; }
    
}