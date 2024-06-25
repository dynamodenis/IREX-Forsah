package org.irex.forsah.service.dto;

import java.util.List;
import java.util.ArrayList;


public class ReviewDetailAttachmentGroupDTO {

    private String questionLabel;
    private List<FileDTO> files;

    public ReviewDetailAttachmentGroupDTO(String questionLabel) {
        this.questionLabel = questionLabel;
        this.files = new ArrayList<>();
    }

    public String getQuestionLabel() {
        return questionLabel;
    }

    public void addFile(FileDTO file) {
        this.files.add(file);
    }

    public List<FileDTO> getFiles() {
        return files;
    }

    public static class FileDTO {
        private String filename;
        private String url;

        public FileDTO(String filename, String url) {
            this.filename = filename;
            this.url = url;
        }

        public String getFilename() {
            return filename;
        }

        public String getUrl() {
            return url;
        }
    } 
}