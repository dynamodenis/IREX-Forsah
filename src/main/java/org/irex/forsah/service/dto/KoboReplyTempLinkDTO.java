package org.irex.forsah.service.dto;



public class KoboReplyTempLinkDTO {
    private String url;
    private String versionUId;
    private String errorMessage;

    public KoboReplyTempLinkDTO() {
        // Empty constructor needed for Jackson.
    }

    public String getUrl() { return url; }

    public void setUrl(String pUrl) { this.url = pUrl; }

    public String getVersionUId() { return versionUId; }

    public void setVersionUId(String pVersionUId) { this.versionUId = pVersionUId; }

    public String getErrorMessage() { return errorMessage; }

    public void setErrorMessage(String pErrorMessage) { this.errorMessage = pErrorMessage; }
    
}