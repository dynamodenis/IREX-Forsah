package org.irex.forsah.web.rest.vm;

/**
 * View Model object for storing the user's username and kobo APIKey.
 */
public class UserNameAndKoboApiKeyVM {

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
