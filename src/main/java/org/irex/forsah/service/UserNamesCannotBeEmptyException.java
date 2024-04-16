package org.irex.forsah.service;

public class UserNamesCannotBeEmptyException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public UserNamesCannotBeEmptyException() {
        super("First name and Last name of user cannot be empty.");
    }
}
