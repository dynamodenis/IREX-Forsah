package org.irex.forsah.service.dto;

public class KoboSurveyPublicDataDTO {
    private String name;
    private String link;

    public KoboSurveyPublicDataDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getName() { return name; }

    public void setName(String pName) { this.name = pName; }

    public String getLink() { return link; }

    public void setLink(String pLink) { this.link = pLink; }
    
}
