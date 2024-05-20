package org.irex.forsah.repository.projections;

public interface ReplyAttachmentProjection {
    String getFilename();
    void setFilename(String filename);

    String getUrl();
    void setUrl(String url);

    String getQuestionLabel();
    void setQuestionLabel(String questionLabel);
}