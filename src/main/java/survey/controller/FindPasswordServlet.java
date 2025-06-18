package survey.controller;

import survey.dao.MemberDAO;
import survey.util.EmailUtil;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/findPassword")
public class FindPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String studentId = request.getParameter("studentId");
        String email = request.getParameter("email");

        MemberDAO dao = new MemberDAO();
        String password = dao.findPasswordByStudentIdAndEmail(studentId, email);

        if (password != null) {
            try {
                EmailUtil.sendPassword(email, password);
                request.setAttribute("result", "입력하신 이메일로 비밀번호가 발송되었습니다.");
                
            } catch (Exception e) {
                request.setAttribute("errorMsg", "이메일 전송에 실패했습니다: " + e.getMessage());
            }
        } else {
            request.setAttribute("errorMsg", "일치하는 회원 정보가 없습니다.");
        }
        request.getRequestDispatcher("findPassword.jsp").forward(request, response);
    }
}
