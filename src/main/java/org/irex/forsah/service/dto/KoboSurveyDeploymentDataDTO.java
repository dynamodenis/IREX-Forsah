package org.irex.forsah.service.dto;

import java.util.ArrayList;
import java.util.List;

public class KoboSurveyDeploymentDataDTO {
    private String name;
    private String link;

    private List<KoboQuestionStructureDTO> attachments;

    public KoboSurveyDeploymentDataDTO() {
        attachments = new ArrayList<KoboQuestionStructureDTO>();
    }

    public String getName() {
        return name;
    }

    public void setName(String pName) {
        this.name = pName;
    }

    public String getLink() {
        return link;
    }

    public void setLink(String pLink) {
        this.link = pLink;
    }

    public List<KoboQuestionStructureDTO> getAttachments() {
        return attachments;
    }

    public void setAttachments(List<KoboQuestionStructureDTO> pAttachments) {
        this.attachments = pAttachments;
    }

    public void addAttachment(KoboQuestionStructureDTO attachment) {
        this.attachments.add(attachment);
    }

    public void addAttachment(String xpath, String label) {
        this.attachments.add(new KoboQuestionStructureDTO(xpath, "", label));
    }

    public void addAttachments(List<KoboQuestionStructureDTO> attachments) {
        this.attachments.addAll(attachments);
    }

}
