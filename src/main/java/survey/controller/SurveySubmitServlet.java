package survey.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import survey.dao.SurveyDAO;
import survey.model.SurveyResponse;

public class SurveySubmitServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        String name = (String) session.getAttribute("name");
        String studentId = (String) session.getAttribute("student_id");
        String surveyType = request.getParameter("survey_type"); // class or school

        if (name == null || studentId == null || surveyType == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        SurveyDAO dao = new SurveyDAO();

        if (dao.hasSubmitted(studentId, surveyType)) {
            response.sendRedirect("already_submitted.jsp?type=" + surveyType);
            return;
        }


        SurveyResponse sr = new SurveyResponse();
        sr.setName(name);
        sr.setStudentId(studentId);
        sr.setSurveyType(surveyType);

        try {
            if ("class".equals(surveyType)) {
                int[] q1 = new int[9];
                int[] q2 = new int[14];
                for (int i = 0; i < 9; i++) {
                    q1[i] = Integer.parseInt(request.getParameter("q1_" + (i + 1)));
                }
                for (int i = 0; i < 14; i++) {
                    q2[i] = Integer.parseInt(request.getParameter("q2_" + (i + 1)));
                }
                sr.setQ1(q1);
                sr.setQ2(q2);

                sr.setOpinionGood(request.getParameter("opinion_good"));
                sr.setOpinionImprove(request.getParameter("opinion_improve"));

            } else if ("school".equals(surveyType)) {
                int schoolQ1 = Integer.parseInt(request.getParameter("school_q1"));
                int schoolQ2 = Integer.parseInt(request.getParameter("school_q2"));
                int schoolQ3 = Integer.parseInt(request.getParameter("school_q3"));
                int schoolQ4 = Integer.parseInt(request.getParameter("school_q4"));

                sr.setSchoolQ1(schoolQ1);
                sr.setSchoolQ2(schoolQ2);
                sr.setSchoolQ3(schoolQ3);
                sr.setSchoolQ4(schoolQ4);

                sr.setOpinionGood(request.getParameter("opinion_good"));
                sr.setOpinionImprove(request.getParameter("opinion_improve"));
            }

            boolean ok;
            if ("school".equals(surveyType)) {
                ok = dao.insertSchoolSurvey(sr);
            } else {
                ok = dao.insertSurvey(sr);
            }
            if (ok) {
                response.sendRedirect("result.jsp"); 
            } else {
                response.setContentType("text/html; charset=UTF-8");
                response.getWriter().println("<h2>설문 저장 실패</h2>");
            }
        } catch (Exception e) {
            response.setContentType("text/html; charset=UTF-8");
            response.getWriter().println("<h2>오류가 발생했습니다.</h2>");
        }
    }
}
