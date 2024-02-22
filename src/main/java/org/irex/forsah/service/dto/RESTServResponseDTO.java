package org.irex.forsah.service.dto;

import java.io.InputStream;
import java.io.Serializable;

/**
 * A DTO to transport a response from a HTTP request.
 */
public class RESTServResponseDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private InputStream response;

    private int code;


    public RESTServResponseDTO() {
        // Empty constructor needed for Jackson.
    }

    public RESTServResponseDTO(InputStream pResponse, int pCode) {
        this.response = pResponse;
        this.code = pCode;
    }    

    public InputStream getResponse() {
        return response;
    }

    public void setResponse(InputStream pResponse) {
        this.response = pResponse;
    }

    public int getCode() {
        return code;
    }

    public void setCode(int pCode) {
        this.code = pCode;
    }

    // prettier-ignore
    @Override
    public String toString() {
        return "RESTServResponseDTO{" +
            "code='" + getCode() + "'" +
            ", response='" + getResponse() + "'" +
            "}";
    }
}
