package survey.model;

import java.sql.Timestamp;

public class SurveyResponse {
	private String name;
	private String studentId;
	private int[] q1; 
	private int[] q2; 
	private String opinionGood;
	private String opinionImprove;
	private String surveyType;
	private Timestamp submittedAt;

	private int schoolQ1;
	private int schoolQ2;
	private int schoolQ3;
	private int schoolQ4;
	
	public SurveyResponse() {
	    this.q1 = new int[9];
	    this.q2 = new int[14];
	}

	public SurveyResponse(String name, String studentId, String surveyType, int[] q1, int[] q2, String opinionGood,
			String opinionImprove, Timestamp submittedAt, int schoolQ1, int schoolQ2, int schoolQ3,
			int schoolQ4) {
		this.name = name;
		this.studentId = studentId;
		this.surveyType = surveyType;
		this.q1 = q1 != null ? q1 : new int[9];
		this.q2 = q2 != null ? q2 : new int[14];
		this.opinionGood = opinionGood;
		this.opinionImprove = opinionImprove;
		this.submittedAt = submittedAt;
		this.schoolQ1 = schoolQ1;
		this.schoolQ2 = schoolQ2;
		this.schoolQ3 = schoolQ3;
		this.schoolQ4 = schoolQ4;
	}

	
	public SurveyResponse(String name, String studentId, String surveyType, int[] q1, int[] q2, String opinionGood,
			String opinionImprove, Timestamp submittedAt) {
		this(name, studentId, surveyType, q1, q2, opinionGood, opinionImprove, submittedAt, 0, 0, 0, 0);
	}

	public SurveyResponse(String name, String studentId, String surveyType, int[] q1, int[] q2, String opinionGood,
			String opinionImprove) {
		this(name, studentId, surveyType, q1, q2, opinionGood, opinionImprove, null, 0, 0, 0, 0);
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

	public int[] getQ1() {
		return q1;
	}

	public void setQ1(int[] q1) {
		this.q1 = q1;
	}

	public int getQ1(int idx) {
		return q1[idx];
	}

	public void setQ1(int idx, int value) {
		this.q1[idx] = value;
	}

	
	public int[] getQ2() {
		return q2;
	}

	public void setQ2(int[] q2) {
		this.q2 = q2;
	}

	public int getQ2(int idx) {
		return q2[idx];
	}

	public void setQ2(int idx, int value) {
		this.q2[idx] = value;
	}


	public String getOpinionGood() {
		return opinionGood;
	}

	public void setOpinionGood(String opinionGood) {
		this.opinionGood = opinionGood;
	}


	public String getOpinionImprove() {
		return opinionImprove;
	}

	public void setOpinionImprove(String opinionImprove) {
		this.opinionImprove = opinionImprove;
	}


	public String getSurveyType() {
		return surveyType;
	}

	public void setSurveyType(String surveyType) {
		this.surveyType = surveyType;
	}


	public Timestamp getSubmittedAt() {
		return submittedAt;
	}

	public void setSubmittedAt(Timestamp submittedAt) {
		this.submittedAt = submittedAt;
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
}
