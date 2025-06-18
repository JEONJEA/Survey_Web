package survey.model;

import java.sql.Timestamp;

public class Response {
    private int id;
    private String studentId;
    private int questionId;
    private String answerText;
    private Timestamp submittedAt;

    public Response() {}

    public Response(int id, String studentId, int questionId, String answerText, Timestamp submittedAt) {
        this.id = id;
        this.studentId = studentId;
        this.questionId = questionId;
        this.answerText = answerText;
        this.submittedAt = submittedAt;
    }

    public Response(String studentId, int questionId, String answerText) {
        this(0, studentId, questionId, answerText, null);
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getStudentId() { return studentId; }
    public void setStudentId(String studentId) { this.studentId = studentId; }

    public int getQuestionId() { return questionId; }
    public void setQuestionId(int questionId) { this.questionId = questionId; }

    public String getAnswerText() { return answerText; }
    public void setAnswerText(String answerText) { this.answerText = answerText; }

    public Timestamp getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(Timestamp submittedAt) { this.submittedAt = submittedAt; }
}
