package org.irex.forsah.service.dto.charts;

public class ChartsQuery {
    private String replyTxt;
    private String path;
    private String institution;
    private String matchingQuestion;

    public ChartsQuery(String replyTxt, String path, String institution, String matchingQuestion) {
        this.replyTxt = replyTxt;
        this.path = path;
        this.institution = institution;
        this.matchingQuestion = matchingQuestion;
    }

    public String getReplyTxt() {
        return replyTxt;
    }

    public void setReplyTxt(String replyTxt) {
        this.replyTxt = replyTxt;
    }

    public String getPath() {
        return path;
    }

    public void setPath(String path) {
        this.path = path;
    }

    public String getInstitution() {
        return institution;
    }

    public void setInstitution(String institution) {
        this.institution = institution;
    }

    public String getMatchingQuestion() {
        return matchingQuestion;
    }

    public void setMatchingQuestion(String matchingQuestion) {
        this.matchingQuestion = matchingQuestion;
    }
}
