package org.irex.forsah.constants;

import java.util.List;

/**
 * Constants to handle SurveyToDo status.
 */
public final class SurveyToDoStatusConstants {
    public static final String PENDING = "pending";
    public static final String ANSWERED = "answered";
    public static final String REJECTED = "rejected";
    public static final String RE_ANSWERED = "reAnswered";
    public static final String APPROVED = "approved";


    public static final List<String> ALL_STATES = List.of(PENDING, REJECTED, ANSWERED, RE_ANSWERED, APPROVED);
    public static final List<String> OPEN = List.of(PENDING, REJECTED, ANSWERED, RE_ANSWERED);
    public static final List<String> WITHOUT_PENDING = List.of(REJECTED, ANSWERED, RE_ANSWERED, APPROVED);

    private SurveyToDoStatusConstants() {}
}