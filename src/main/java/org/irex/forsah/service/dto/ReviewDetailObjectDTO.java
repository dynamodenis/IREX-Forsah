package org.irex.forsah.service.dto;

import java.util.List;

public class ReviewDetailObjectDTO {
    
    // SurveyToDo
    private Long todoId;
    private String todoStatus;
    private Long todoSurveyId;
    private Long todoReplyId;
    private String todoComment;

    // Survey
    private String surveyName;
    private String surveyKoboId;

    // Reply
    private Long replyKoboId;
    private String replySubmmitter;
    private String replyDate;
    private String replyTmpLink;
    private String replyReviewComment;


    private List<ReviewDetailAttachmentGroupDTO> attachments;


    public ReviewDetailObjectDTO() {
        // Empty constructor needed for Jackson.
        replyTmpLink = "";
    }

    public Long getTodoId() { return todoId; }

    public void setTodoId(Long pTodoId) { this.todoId = pTodoId; }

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

    public List<ReviewDetailAttachmentGroupDTO> getAttachments() { return attachments; }

    public void setAttachments(List<ReviewDetailAttachmentGroupDTO> pAttachments) { this.attachments = pAttachments; }
    
}