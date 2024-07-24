package org.irex.forsah.constants;

/**
 * Constants to define the reasons why a Institution is not deleteable.
 */
public final class InstitutionIsNotDeleteableConstants {
    public static final int HAVE_USERS = 1;
    public static final int HAVE_SURVEYS = 2;
    public static final int HAVE_SURVEYS_AND_USERS = 3;

    private InstitutionIsNotDeleteableConstants() {}
}