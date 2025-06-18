package survey.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import survey.dao.SurveyDAO;
import survey.model.SchoolSurveyResponse;
import survey.model.SurveyResponse;

public class MySurveyServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {
	    HttpSession session = req.getSession();
	    String studentId = (String) session.getAttribute("student_id");
	    String surveyType = req.getParameter("type");

	    if (studentId == null || surveyType == null) {
	        resp.sendRedirect(req.getContextPath() + "/login.jsp");
	        return;
	    }

	    SurveyDAO dao = new SurveyDAO();
	    boolean canEdit = false;

	    if ("school".equals(surveyType)) {
	        SchoolSurveyResponse schoolResp = dao.getSchoolResponseByStudent(studentId);
	        if (schoolResp != null && schoolResp.getSubmittedAt() != null) {
	            long now = System.currentTimeMillis();
	            long submitted = schoolResp.getSubmittedAt().getTime();
	            canEdit = (now - submitted) <= (10 * 60 * 1000);
	        }
	        req.setAttribute("mySchoolResponse", schoolResp);
	        req.setAttribute("canEdit", canEdit);
	        req.setAttribute("surveyType", surveyType);
	        req.getRequestDispatcher("/mySchoolSurvey.jsp").forward(req, resp);
	    } else if ("class".equals(surveyType)) {
	        SurveyResponse myResponse = dao.getResponseByStudent(studentId, "class");
	        if (myResponse != null && myResponse.getSubmittedAt() != null) {
	            long now = System.currentTimeMillis();
	            long submitted = myResponse.getSubmittedAt().getTime();
	            canEdit = (now - submitted) <= (10 * 60 * 1000);
	        }
	        req.setAttribute("myResponse", myResponse);
	        req.setAttribute("canEdit", canEdit);
	        req.setAttribute("surveyType", surveyType);
	        req.getRequestDispatcher("/myClassSurvey.jsp").forward(req, resp);
	    }
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	        throws ServletException, IOException {

	    HttpSession session = req.getSession();
	    String studentId = (String) session.getAttribute("student_id");
	    String name = (String) session.getAttribute("name");
	    String surveyType = req.getParameter("type");

	    if (studentId == null || name == null || surveyType == null) {
	        resp.sendRedirect(req.getContextPath() + "/login.jsp");
	        return;
	    }

	    try {
	        SurveyDAO dao = new SurveyDAO();
	        boolean updated = false;

	        if ("class".equals(surveyType)) {
	            int[] q1 = new int[9];
	            for (int i = 0; i < 9; i++) {
	                q1[i] = parseInt(req.getParameter("q1_" + (i + 1)));
	            }

	            int[] q2 = new int[14];
	            for (int i = 0; i < 14; i++) {
	                q2[i] = parseInt(req.getParameter("q2_" + (i + 1)));
	            }

	            String opinionGood = nvl(req.getParameter("opinion_good"));
	            String opinionImprove = nvl(req.getParameter("opinion_improve"));

	            SurveyResponse response = new SurveyResponse(name, studentId, surveyType, q1, q2, opinionGood, opinionImprove);
	            updated = dao.updateResponse(response);

	            if (updated) {
	                resp.sendRedirect(req.getContextPath() + "/mySurvey?type=" + surveyType + "&updated=true");
	            } else {
	                req.setAttribute("error", "응답 수정에 실패했습니다.");
	                req.setAttribute("myResponse", response);
	                req.setAttribute("canEdit", true);
	                req.setAttribute("surveyType", surveyType);
	                req.getRequestDispatcher("/myClassSurvey.jsp").forward(req, resp);
	            }
	        } else if ("school".equals(surveyType)) {
	            String schoolQ1 = nvl(req.getParameter("school_q1"));
	            String schoolQ2 = nvl(req.getParameter("school_q2"));
	            String schoolQ3 = nvl(req.getParameter("school_q3"));
	            String schoolQ4 = nvl(req.getParameter("school_q4"));
	            String opinionGood = nvl(req.getParameter("opinion_good"));

	            SchoolSurveyResponse response = new SchoolSurveyResponse();
	            response.setName(name);
	            response.setStudentId(studentId);
	            response.setSchoolQ1(parseInt(schoolQ1));
	            response.setSchoolQ2(parseInt(schoolQ2));
	            response.setSchoolQ3(parseInt(schoolQ3));
	            response.setSchoolQ4(parseInt(schoolQ4));
	            response.setOpinionGood(opinionGood);

	            updated = dao.updateSchoolResponse(response);

	            if (updated) {
	                resp.sendRedirect(req.getContextPath() + "/mySurvey?type=" + surveyType + "&updated=true");
	            } else {
	                req.setAttribute("error", "응답 수정에 실패했습니다.");
	                req.setAttribute("mySchoolResponse", response);
	                req.setAttribute("canEdit", true);
	                req.setAttribute("surveyType", surveyType);
	                req.getRequestDispatcher("/mySchoolSurvey.jsp").forward(req, resp);
	            }
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        req.setAttribute("error", "입력값이 잘못되었습니다.");
	        req.setAttribute("surveyType", surveyType);
	        if ("school".equals(surveyType)) {
	            req.getRequestDispatcher("/mySchoolSurvey.jsp").forward(req, resp);
	        } else {
	            req.getRequestDispatcher("/myClassSurvey.jsp").forward(req, resp);
	        }
	    }
	}



    private int parseInt(String s) {
        try {
            return Integer.parseInt(s);
        } catch (Exception e) {
            return 0; // 혹은 throw로 던져도 됨
        }
    }

    private String nvl(String v) {
        return (v == null) ? "" : v.trim();
    }
}
