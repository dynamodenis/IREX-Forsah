package org.irex.forsah.service.dto;

import java.io.Serializable;

/**
 * A DTO object for storing the user's username and kobo APIKey.
 */
public class UserNameAndKoboApiKeyDTO implements Serializable {

    private String apiKey;

    private String username;

    public String getApiKey() {
        return apiKey;
    }

    public void setKey(String pKey) {
        this.apiKey = pKey;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String pUsername) {
        this.username = pUsername;
    }

    public boolean isComplete() {
        return (apiKey != null && !apiKey.isEmpty() && username != null && !username.isEmpty());
    }
}
