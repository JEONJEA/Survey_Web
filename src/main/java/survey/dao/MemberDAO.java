package survey.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import survey.model.Member;
import survey.util.DBUtil;

public class MemberDAO {

    // 회원 가입
    public boolean insert(Member m) {
        String sql = "INSERT INTO MEMBER (name, student_id, password, email) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, m.getName());
            pstmt.setString(2, m.getStudentId());
            pstmt.setString(3, m.getPassword());
            pstmt.setString(4, m.getEmail());
            return pstmt.executeUpdate() == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 학번 중복 체크
    public boolean exists(String studentId) {
        String sql = "SELECT 1 FROM MEMBER WHERE student_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 로그인 
    public Member login(String studentId, String password) {
        String sql = "SELECT * FROM MEMBER WHERE student_id = ? AND password = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, studentId);
            pstmt.setString(2, password);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Member m = new Member();
                m.setName(rs.getString("name"));
                m.setStudentId(rs.getString("student_id"));
                m.setPassword(rs.getString("password"));
                m.setEmail(rs.getString("email"));
                return m;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 설문 중복 방지
    public boolean hasSubmitted(String studentId) {
        String sql = "SELECT 1 FROM SURVEY_RESPONSE WHERE student_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public String findPasswordByStudentIdAndEmail(String studentId, String email) {
        String sql = "SELECT password FROM member WHERE student_id=? AND email=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentId);
            ps.setString(2, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getString("password");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    
    public boolean checkUserExists(String studentId, String email) {
        String sql = "SELECT COUNT(*) FROM member WHERE student_id = ? AND email = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, studentId);
            pstmt.setString(2, email);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    int count = rs.getInt(1);
                    return count > 0;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public boolean savePasswordResetToken(String studentId, String token) {
        String sql = "UPDATE member SET password_reset_token = ?, token_expiry = DATEADD('MINUTE', 30, CURRENT_TIMESTAMP) WHERE student_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, token);
            pstmt.setString(2, studentId);
            int affected = pstmt.executeUpdate();
            return affected > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }


}
