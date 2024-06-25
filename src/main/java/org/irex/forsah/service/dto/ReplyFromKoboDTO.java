package org.irex.forsah.service.dto;

import java.io.Serializable;
import java.util.List;
import java.util.Map;

/**
 * A DTO representing a user, with only the public attributes.
 */
public class ReplyFromKoboDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String surveyId;

    private String surveyVersion;

    private Integer locatorId;

    private Long koboIdResponse;

    private String koboIdStrResponse;

    private Long todoId;

    private Long userId;

    private List<Map<String, String>> calculatedFields;

    private List<Map<String, String>> replies;

    private List<KoboAttachmentDTO> attachments;

    public ReplyFromKoboDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getSurveyId() { return surveyId; }

    public void setSurveyId(String pSurveyId) { this.surveyId = pSurveyId; }

    public String getSurveyVersion() { return surveyVersion; }

    public void setSurveyVersion(String pSurveyVersion) { this.surveyVersion = pSurveyVersion; }

    public Integer getLocatorId() { return locatorId; }

    public void setLocatorId(Integer pLocatorId) { this.locatorId = pLocatorId; }

    public Long getKoboIdResponse() { return koboIdResponse; }

    public String getKoboIdStrResponse() { return koboIdStrResponse; }

    public void setKoboIdStrResponse(String pKoboIdStrResponse) { this.koboIdStrResponse = pKoboIdStrResponse; }

    public void setKoboIdResponse(Long pKoboIdResponse) { this.koboIdResponse = pKoboIdResponse; }

    public Long getTodoId() { return todoId; }

    public void setTodoId(Long pTodoId) { this.todoId = pTodoId; }

    public Long getUserId() { return userId; }

    public void setUserId(Long pUserId) { this.userId = pUserId; }

    public List<Map<String, String>> getCalculatedFields() {  return calculatedFields; }

    public void setCalculatedFields(List<Map<String, String>> pCalculatedFields) {
        this.calculatedFields = pCalculatedFields;
    }

    public List<Map<String, String>> getReplies() {  return replies; }

    public void setReplies(List<Map<String, String>> pReplies) {
        this.replies = pReplies;
    }

    public List<KoboAttachmentDTO> getAttachments() { return attachments; }

    public void setAttachments(List<KoboAttachmentDTO> pAttachments) {
        this.attachments = pAttachments;
    }

    public Boolean hasSurveyId() { 
        return (surveyId != null && !surveyId.isBlank()); 
    }


    // prettier-ignore
    // @Override
    // public String toString() {
    //     return "KoboFieldDTO{" +
    //         "key='" + getKey() + "'" +
    //         ", value='" + getValue() + "'" +
    //         ", type='" + getType() + "'" +
    //         "}";
    // }
}
