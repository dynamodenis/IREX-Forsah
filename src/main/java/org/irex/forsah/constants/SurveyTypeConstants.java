package org.irex.forsah.constants;

import java.util.List;

/**
 * Constants to handle TYPE of survey
 */
public final class SurveyTypeConstants {
    public static final String DATA_COLLECTION = "data_collection";
    public static final String DATA_ANALYSIS_SCORING = "data_analysis";

    public static final List<String> ALL_TYPES = List.of(DATA_COLLECTION, DATA_ANALYSIS_SCORING);

    private SurveyTypeConstants() {}
}