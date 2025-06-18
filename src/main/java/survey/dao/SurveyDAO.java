package survey.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import survey.model.SchoolSurveyResponse;
import survey.model.SurveyResponse;
import survey.util.DBUtil;

public class SurveyDAO {

   
	public boolean insertSurvey(SurveyResponse response) {
		String sql = "INSERT INTO survey_response (" +
			    "name, student_id, " +
			    "q1_1, q1_2, q1_3, q1_4, q1_5, q1_6, q1_7, q1_8, q1_9, " +
			    "q2_1, q2_2, q2_3, q2_4, q2_5, q2_6, q2_7, q2_8, q2_9, " +
			    "q2_10, q2_11, q2_12, q2_13, q2_14, " +
			    "opinion_good, opinion_improve, survey_type, " + 
			    "school_q1, school_q2, school_q3, school_q4" +    
			") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

	    try (Connection conn = DBUtil.getConnection();
	         PreparedStatement pstmt = conn.prepareStatement(sql)) {

	        int idx = 1;
	        pstmt.setString(idx++, response.getName());
	        pstmt.setString(idx++, response.getStudentId());

	        int[] q1 = response.getQ1();
	        for (int i = 0; i < 9; i++) pstmt.setInt(idx++, q1 != null ? q1[i] : 0);

	        int[] q2 = response.getQ2();
	        for (int i = 0; i < 14; i++) pstmt.setInt(idx++, q2 != null ? q2[i] : 0);

	        pstmt.setString(idx++, response.getOpinionGood());
	        pstmt.setString(idx++, response.getOpinionImprove());
	        pstmt.setString(idx++, response.getSurveyType());
	        // submitted_at은 SQL에서 CURRENT_TIMESTAMP 사용 중

	        pstmt.setInt(idx++, response.getSchoolQ1());
	        pstmt.setInt(idx++, response.getSchoolQ2());
	        pstmt.setInt(idx++, response.getSchoolQ3());
	        pstmt.setInt(idx++, response.getSchoolQ4());

	        return pstmt.executeUpdate() > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	        return false;
	    }
	}



    public boolean hasSubmitted(String studentId, String surveyType) {
        String sql = "SELECT COUNT(*) FROM survey_response WHERE student_id = ? AND survey_type = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentId);
            ps.setString(2, surveyType);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 내 응답
    public SurveyResponse getResponseByStudent(String studentId, String surveyType) {
        String sql = "SELECT * FROM survey_response WHERE student_id = ? AND survey_type = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentId);
            ps.setString(2, surveyType);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                String name = rs.getString("name");
                String good = rs.getString("opinion_good");
                String improve = rs.getString("opinion_improve");
                Timestamp ts = rs.getTimestamp("submitted_at");
                if ("class".equals(surveyType)) {
                    int[] q1 = new int[9];
                    for (int i = 0; i < 9; i++) q1[i] = rs.getInt("q1_" + (i + 1));
                    int[] q2 = new int[14];
                    for (int i = 0; i < 14; i++) q2[i] = rs.getInt("q2_" + (i + 1));
                    return new SurveyResponse(name, studentId, surveyType, q1, q2, good, improve, ts);
                } else if ("school".equals(surveyType)) {
                    int schoolQ1 = rs.getInt("school_q1");
                    int schoolQ2 = rs.getInt("school_q2");
                    int schoolQ3 = rs.getInt("school_q3");
                    int schoolQ4 = rs.getInt("school_q4");
                    
                    return new SurveyResponse(
                        name, studentId, surveyType,
                        null, null, 
                        good, null, ts, 
                        schoolQ1, schoolQ2, schoolQ3, schoolQ4
                    );
                } else {
                    return null; 
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }


    // 내 응답 수정
    public boolean updateResponse(SurveyResponse r) {
        String sql = "UPDATE survey_response SET "
                   + "q1_1=?,q1_2=?,q1_3=?,q1_4=?,q1_5=?,q1_6=?,q1_7=?,q1_8=?,q1_9=?,"
                   + "q2_1=?,q2_2=?,q2_3=?,q2_4=?,q2_5=?,q2_6=?,q2_7=?,q2_8=?,q2_9=?,q2_10=?,"
                   + "q2_11=?,q2_12=?,q2_13=?,q2_14=?,"
                   + "opinion_good=?, opinion_improve=?, submitted_at=CURRENT_TIMESTAMP "
                   + "WHERE student_id=? AND survey_type=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            int idx = 1;
            for (int v : r.getQ1()) ps.setInt(idx++, v);
            for (int v : r.getQ2()) ps.setInt(idx++, v);
            ps.setString(idx++, r.getOpinionGood());
            ps.setString(idx++, r.getOpinionImprove());
            ps.setString(idx++, r.getStudentId());
            ps.setString(idx,   r.getSurveyType());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<SurveyResponse> getAllResponses(String surveyType) {
        List<SurveyResponse> list = new ArrayList<>();
        String sql = "SELECT * FROM survey_response WHERE survey_type = ? ORDER BY student_id";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, surveyType);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String name    = rs.getString("name");
                    String id      = rs.getString("student_id");
                    String good    = rs.getString("opinion_good");
                    String improve = rs.getString("opinion_improve");
                    Timestamp ts   = rs.getTimestamp("submitted_at");
                    String type    = rs.getString("survey_type");

                    if ("class".equals(type)) {
                        int[] q1 = new int[9];
                        int[] q2 = new int[14];
                        for (int i = 0; i < 9; i++)  q1[i] = rs.getInt("q1_" + (i + 1));
                        for (int i = 0; i < 14; i++) q2[i] = rs.getInt("q2_" + (i + 1));

                        list.add(new SurveyResponse(name, id, type, q1, q2, good, improve, ts));
                    } else if ("school".equals(type)) {
                        int schoolQ1 = rs.getInt("school_q1");
                        int schoolQ2 = rs.getInt("school_q2");
                        int schoolQ3 = rs.getInt("school_q3");
                        int schoolQ4 = rs.getInt("school_q4");

                        list.add(new SurveyResponse(
                            name, id, type,
                            null, null,  // q1, q2 없음
                            good, improve, ts,
                            schoolQ1, schoolQ2, schoolQ3, schoolQ4
                        ));
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    
    // 평균 점수 
    public double[] getAverageScores(String surveyType) {
        String sql =
              "SELECT "
            + " AVG(q1_1), AVG(q1_2), AVG(q1_3), AVG(q1_4), AVG(q1_5), AVG(q1_6), AVG(q1_7), AVG(q1_8), AVG(q1_9),"
            + " AVG(q2_1), AVG(q2_2), AVG(q2_3), AVG(q2_4), AVG(q2_5), AVG(q2_6), AVG(q2_7), AVG(q2_8), AVG(q2_9),"
            + " AVG(q2_10), AVG(q2_11), AVG(q2_12), AVG(q2_13), AVG(q2_14),"
            + " ("
            + "   (AVG(q1_1)+AVG(q1_2)+AVG(q1_3)+AVG(q1_4)+AVG(q1_5)+AVG(q1_6)+AVG(q1_7)+AVG(q1_8)+AVG(q1_9)"
            + "    +AVG(q2_1)+AVG(q2_2)+AVG(q2_3)+AVG(q2_4)+AVG(q2_5)+AVG(q2_6)+AVG(q2_7)+AVG(q2_8)+AVG(q2_9)"
            + "    +AVG(q2_10)+AVG(q2_11)+AVG(q2_12)+AVG(q2_13)+AVG(q2_14)"
            + "   )/23.0"
            + " ) AS overall_avg"
            + " FROM survey_response WHERE survey_type = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps   = conn.prepareStatement(sql)) {
            ps.setString(1, surveyType);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return new double[24];
                double[] avgs = new double[24];
                for (int i = 0; i < 9; i++) avgs[i] = rs.getDouble(i + 1);
                for (int i = 0; i < 14; i++) avgs[9 + i] = rs.getDouble(9 + i + 1);
                avgs[23] = rs.getDouble(24);
                return avgs;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return new double[24];
        }
    }
    public boolean insertSchoolSurvey(SurveyResponse sr) {
        String sql = "INSERT INTO survey_response (" +
                "name, student_id, survey_type, " +
                "school_q1, school_q2, school_q3, school_q4, " +
                "opinion_good, opinion_improve" +
                ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
        	pstmt.setString(1, sr.getName());
        	pstmt.setString(2, sr.getStudentId());
        	pstmt.setString(3, "school");
        	pstmt.setInt(4, sr.getSchoolQ1());   
        	pstmt.setInt(5, sr.getSchoolQ2());  
        	pstmt.setInt(6, sr.getSchoolQ3());   
        	pstmt.setInt(7, sr.getSchoolQ4());   
        	pstmt.setString(8, sr.getOpinionGood());
        	pstmt.setString(9, sr.getOpinionImprove());
            return pstmt.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public double[] getSchoolAverageScores() {
        String sql =
            "SELECT " +
            "AVG(school_q1), AVG(school_q2), AVG(school_q3), AVG(school_q4), " +
            "(AVG(school_q1) + AVG(school_q2) + AVG(school_q3) + AVG(school_q4)) / 4.0 AS overall_avg " +
            "FROM survey_response WHERE survey_type = 'school'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                double[] avg = new double[5];
                for (int i = 0; i < 5; i++) avg[i] = rs.getDouble(i + 1);
                return avg;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return new double[5];
    }
    public boolean updateSchoolResponse(SurveyResponse response) {
        String sql = "UPDATE survey_response SET school_q1=?, school_q2=?, school_q3=?, school_q4=?, opinion_good=?, submitted_at=NOW() " +
                     "WHERE student_id=? AND survey_type='school'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, response.getSchoolQ1());
            pstmt.setInt(2, response.getSchoolQ2());
            pstmt.setInt(3, response.getSchoolQ3());
            pstmt.setInt(4, response.getSchoolQ4());
            pstmt.setString(5, response.getOpinionGood());
            pstmt.setString(6, response.getStudentId());
            return pstmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public SchoolSurveyResponse getSchoolResponseByStudent(String studentId) {
        String sql = "SELECT * FROM survey_response WHERE student_id = ? AND survey_type = 'school'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                SchoolSurveyResponse resp = new SchoolSurveyResponse();
                resp.setName(rs.getString("name"));
                resp.setStudentId(rs.getString("student_id"));
                resp.setSchoolQ1(rs.getInt("school_q1"));
                resp.setSchoolQ2(rs.getInt("school_q2"));
                resp.setSchoolQ3(rs.getInt("school_q3"));
                resp.setSchoolQ4(rs.getInt("school_q4"));
                resp.setOpinionGood(rs.getString("opinion_good"));
                resp.setSubmittedAt(rs.getTimestamp("submitted_at"));
                return resp;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
    public boolean updateSchoolResponse(SchoolSurveyResponse sr) {
        String sql = "UPDATE survey_response SET " +
                "school_q1=?, school_q2=?, school_q3=?, school_q4=?, opinion_good=?, submitted_at=NOW() " +
                "WHERE student_id=? AND survey_type='school'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
        	pstmt.setInt(1, sr.getSchoolQ1());
        	pstmt.setInt(2, sr.getSchoolQ2());
        	pstmt.setInt(3, sr.getSchoolQ3());
        	pstmt.setInt(4, sr.getSchoolQ4());
        	pstmt.setString(5, sr.getOpinionGood());
        	pstmt.setString(6, sr.getStudentId());
            return pstmt.executeUpdate() == 1;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    public List<SchoolSurveyResponse> getAllSchoolResponses() {
        List<SchoolSurveyResponse> list = new ArrayList<>();
        String sql = "SELECT * FROM survey_response WHERE survey_type = 'school' ORDER BY student_id";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                SchoolSurveyResponse resp = new SchoolSurveyResponse(
                    rs.getString("name"),
                    rs.getString("student_id"),
                    rs.getInt("school_q1"),
                    rs.getInt("school_q2"),
                    rs.getInt("school_q3"),
                    rs.getInt("school_q4"),
                    rs.getString("opinion_good"),
                    rs.getTimestamp("submitted_at")
                );
                list.add(resp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    



}
