package org.irex.forsah.constants;

import java.util.List;

/**
 * Constants to handle SurveyToDo status.
 */
public final class SurveyToDoStatusConstants {
    public static final String PENDING = "pending";
    public static final String OPENED = "opened";
    public static final String ANSWERED = "answered";

    public static final List<String> ALL_STATES = List.of(PENDING, OPENED, ANSWERED);

    private SurveyToDoStatusConstants() {}
}