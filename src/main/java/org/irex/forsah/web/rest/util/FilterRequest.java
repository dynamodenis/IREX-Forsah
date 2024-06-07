package org.irex.forsah.web.rest.util;

public class FilterRequest {
    private String userLogin;
    private boolean useDefaults;

    // getters and setters
    public String getUserLogin() {
        return userLogin;
    }

    public void setUserLogin(String userLogin) {
        this.userLogin = userLogin;
    }

    public boolean isUseDefaults() {
        return useDefaults;
    }
}
