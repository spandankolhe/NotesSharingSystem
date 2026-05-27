package model;

public class Note {

    private String title;
    private String subject;
    private String filename;
    private String filepath;
    private String uploadedBy;

    public Note() {
    }

    public Note(String title, String subject, String filename,
                String filepath, String uploadedBy) {

        this.title = title;
        this.subject = subject;
        this.filename = filename;
        this.filepath = filepath;
        this.uploadedBy = uploadedBy;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public String getFilename() {
        return filename;
    }

    public void setFilename(String filename) {
        this.filename = filename;
    }

    public String getFilepath() {
        return filepath;
    }

    public void setFilepath(String filepath) {
        this.filepath = filepath;
    }

    public String getUploadedBy() {
        return uploadedBy;
    }

    public void setUploadedBy(String uploadedBy) {
        this.uploadedBy = uploadedBy;
    }
}
