package survey.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import survey.dao.MemberDAO;
import survey.model.Member;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String studentId = req.getParameter("studentId");
        String password  = req.getParameter("password");

        HttpSession session = req.getSession();
        String ctx = req.getContextPath();

        // 관리자 로그인, 학번 : 0000, 비밀번호 : admin
        if ("0000".equals(studentId) && "admin".equals(password)) {
            session.setAttribute("name", "관리자");
            session.setAttribute("student_id", studentId); 
            resp.sendRedirect(ctx + "/admin.jsp");
            return;
        }


        MemberDAO dao = new MemberDAO();
        Member m = dao.login(studentId, password);

        if (m != null) {
            session.setAttribute("name", m.getName());
            session.setAttribute("student_id", studentId);

            resp.sendRedirect(ctx + "/surveySelect.jsp");
        } else { 
            req.setAttribute("error", "학번 또는 비밀번호가 틀렸습니다.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }

    }
}
