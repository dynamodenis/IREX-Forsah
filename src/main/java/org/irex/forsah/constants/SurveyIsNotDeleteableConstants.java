package org.irex.forsah.constants;

/**
 * Constants to define the reasons why a survey is not deleteable.
 */
public final class SurveyIsNotDeleteableConstants {
    public static final int HAVE_REPLIES = 1;
    public static final int HAVE_TODOS_NOT_PENDING = 2;
    public static final int HAVE_TODOS_PENDING = 3;

    private SurveyIsNotDeleteableConstants() {}
}