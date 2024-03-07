package org.irex.forsah.service.dto;

import java.io.Serializable;

/**
 * A class used to respond all request with same format
 */
public class ResponseDTO implements Serializable {

    private static final long serialVersionUID = 1L;

    private String message;
    private Object data;
    private Boolean isError;

    public ResponseDTO() {
        // Empty constructor needed for Jackson.
    }

    public ResponseDTO(String pMessage, Object pData) {
        this.message = pMessage;
        this.data = pData;
        this.isError = false;
    }

    public ResponseDTO(String pMessage, Object pData, Boolean pIsError) {
        this.message = pMessage;
        this.data = pData;
        this.isError = pIsError;
    }

    
    public String getMessage() {
        return message;
    }

    public void setMessage(String pMessage) {
        this.message = pMessage;
    }

    public Object getData() {
        return data;
    }

    public void setData(Object pData) {
        this.data = pData;
    }

    public Boolean getIsError() {
        return isError;
    }

    public void setIsError(Boolean pIsError) {
        this.isError = pIsError;
    }
    

    // prettier-ignore
    @Override
    public String toString() {
        String dataString = this.data == null ? "" : this.data.toString();
        return "ResponseDTO { " +
            "Message = '" + message + '\'' +
            ", Data = '" + dataString + '\'' +
            " } ";
    }
}
