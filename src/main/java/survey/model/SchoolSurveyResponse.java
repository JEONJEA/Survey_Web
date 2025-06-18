package survey.model;

import java.sql.Timestamp;

/**
 * 학교 설문 응답 전용 모델
 */
public class SchoolSurveyResponse {
    private String name;
    private String studentId;
    private int schoolQ1;
    private int schoolQ2;
    private int schoolQ3;
    private int schoolQ4;
    private String opinionGood;
    private Timestamp submittedAt;


    public SchoolSurveyResponse() {}


    public SchoolSurveyResponse(String name, String studentId,
                               int schoolQ1, int schoolQ2, int schoolQ3, int schoolQ4,
                               String opinionGood, Timestamp submittedAt) {
        this.name = name;
        this.studentId = studentId;
        this.schoolQ1 = schoolQ1;
        this.schoolQ2 = schoolQ2;
        this.schoolQ3 = schoolQ3;
        this.schoolQ4 = schoolQ4;
        this.opinionGood = opinionGood;
        this.submittedAt = submittedAt;
    }


    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public String getStudentId() {
        return studentId;
    }
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }


    public int getSchoolQ1() {
        return schoolQ1;
    }
    public void setSchoolQ1(int schoolQ1) {
        this.schoolQ1 = schoolQ1;
    }

    public int getSchoolQ2() {
        return schoolQ2;
    }
    public void setSchoolQ2(int schoolQ2) {
        this.schoolQ2 = schoolQ2;
    }

    public int getSchoolQ3() {
        return schoolQ3;
    }
    public void setSchoolQ3(int schoolQ3) {
        this.schoolQ3 = schoolQ3;
    }

    public int getSchoolQ4() {
        return schoolQ4;
    }
    public void setSchoolQ4(int schoolQ4) {
        this.schoolQ4 = schoolQ4;
    }

    public String getOpinionGood() {
        return opinionGood == null ? "" : opinionGood;
    }
    public void setOpinionGood(String opinionGood) {
        this.opinionGood = opinionGood;
    }

    public Timestamp getSubmittedAt() {
        return submittedAt;
    }
    public void setSubmittedAt(Timestamp submittedAt) {
        this.submittedAt = submittedAt;
    }
}
