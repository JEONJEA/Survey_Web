package survey.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import survey.dao.SurveyDAO;

public class CheckSurveyServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    
    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8"); 


        HttpSession session = request.getSession();
        String studentId = (String) session.getAttribute("student_id");

        String surveyId = request.getParameter("survey_id");

        
        if (studentId == null || surveyId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        SurveyDAO dao = new SurveyDAO();
        boolean already = dao.hasSubmitted(studentId, surveyId); 
        if (already) {
        	response.sendRedirect("already_submitted.jsp?type=" + surveyId);
            return;
        } else {
            if ("class".equals(surveyId)) {
                request.getRequestDispatcher("/surveyClass.jsp").forward(request, response);
                return;
            } else if ("school".equals(surveyId)) {
                request.getRequestDispatcher("/surveySchool.jsp").forward(request, response);
                return;
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown survey type.");
                return;
            }
        }


    }
}
