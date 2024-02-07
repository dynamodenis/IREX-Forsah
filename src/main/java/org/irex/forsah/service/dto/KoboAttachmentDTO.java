package org.irex.forsah.service.dto;

import java.io.Serializable;

/**
 * A DTO representing a user, with only the public attributes.
 */
public class KoboAttachmentDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String name;

    private String urlDownload;


    public KoboAttachmentDTO() {
        // Empty constructor needed for Jackson.
    }

    public KoboAttachmentDTO(String pName, String pUrlDownload) {
        this.name = pName;
        this.urlDownload = pUrlDownload;
    }    

    public  String getName() {
        return name;
    }

    public void setName(String pName) {
        this.name = pName;
    }

    public String getUrlDownload() {
        return urlDownload;
    }

    public void setUrlDownload(String pUrlDownload) {
        this.urlDownload = pUrlDownload;
    }


    // prettier-ignore
    @Override
    public String toString() {
        return "KoboAttachmentDTO{" +
            "name='" + getName() + "'" +
            ", urlDownload='" + getUrlDownload() + "'" +
            "}";
    }
}
