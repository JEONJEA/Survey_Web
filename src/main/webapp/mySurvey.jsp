<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="survey.model.SurveyResponse" %>
<%@ page import="survey.model.SchoolSurveyResponse" %>
<%
    String studentId = (String) session.getAttribute("student_id");
    String name = (String) session.getAttribute("name");
    if (studentId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String surveyType = (String) request.getAttribute("surveyType"); 
    Boolean canEdit = (Boolean) request.getAttribute("canEdit");

    // class/school 분기
    SurveyResponse classResp = null;
    SchoolSurveyResponse schoolResp = null;

    if ("class".equals(surveyType)) {
        classResp = (SurveyResponse) request.getAttribute("myResponse");
        if (classResp == null) {
            response.sendRedirect("surveyList.jsp");
            return;
        }
    } else if ("school".equals(surveyType)) {
        schoolResp = (SchoolSurveyResponse) request.getAttribute("mySchoolResponse");
        if (schoolResp == null) {
            response.sendRedirect("surveyList.jsp");
            return;
        }
    } else {
        response.sendRedirect("surveyList.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>내 설문 확인/수정</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; }
    .card { margin-top: 30px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
    .form-check-label { margin-right: 1rem; }
  </style>
</head>
<body>
  <div class="container">
    <div class="card">
      <div class="card-header bg-info text-white text-center">
        <h4 class="mb-0">내 설문 응답 확인/수정</h4>
      </div>
      <div class="card-body">
        <p>제출 시각:
          <strong>
            <% if ("class".equals(surveyType)) { %>
              <%= classResp.getSubmittedAt() %>
            <% } else { %>
              <%= schoolResp.getSubmittedAt() %>
            <% } %>
          </strong>
        </p>
        <% if (!canEdit) { %>
          <div class="alert alert-warning">
            수정 가능 기간(제출 후 10분)이 지났습니다.
          </div>
        <% } %>
        <form action="<%= request.getContextPath() %>/mySurvey" method="post">
          <input type="hidden" name="type" value="<%= surveyType %>">
          <input type="hidden" name="name" value="<%= name %>">
<% if ("class".equals(surveyType)) { %>
    <% String[] q1Texts = {
      "수업내용이 체계적으로 구성되었다.",
      "출결 관리가 철저히 이루어졌다.",
      "수업 목표가 명확하게 제시되었다.",
      "강의 내용이 흥미롭고 이해하기 쉬웠다.",
      "교재 및 자료가 유익하고 적절하였다.",
      "과제 및 시험이 수업 목표에 부합하였다.",
      "강의 진행 속도와 방식이 적절하였다.",
      "학생 질문에 성실히 응답하였다.",
      "학습 동기 부여에 도움이 되었다."
    };
    for (int i = 0; i < q1Texts.length; i++) { %>
      <div class="mb-3">
        <label class="form-label"><strong>문항 <%= i+1 %>:</strong> <%= q1Texts[i] %></label><br/>
        <% for (int s = 5; s >= 1; s--) { %>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio"
                   name="q1_<%= i+1 %>" value="<%= s %>"
                   <%= classResp.getQ1()[i] == s ? "checked" : "" %>
                   <%= canEdit ? "" : "disabled" %>>
            <label class="form-check-label"><%= s %></label>
          </div>
        <% } %>
      </div>
    <% } %>
    <% String[] q2Texts = {
      "강의 준비가 철저하였다.",
      "수업 내용을 명확히 전달하였다.",
      "학생과 상호작용에 적극적이었다.",
      "학습 자료 활용이 효과적이었다.",
      "수업이 흥미를 유도하였다.",
      "공정한 평가가 이루어졌다.",
      "학습 상태를 지속적으로 파악하였다.",
      "수업 외 상담에 성실히 응하였다.",
      "강의 목표에 충실하였다.",
      "수업 시간 약속을 잘 지켰다.",
      "실생활과 연계하여 설명하였다.",
      "IT기기를 활용하였다.",
      "자율적 참여를 유도하였다.",
      "피드백을 제공하였다."
    };
    for (int i = 0; i < q2Texts.length; i++) { %>
      <div class="mb-3">
        <label class="form-label"><strong>문항 <%= i+1 %>:</strong> <%= q2Texts[i] %></label><br/>
        <% for (int s = 5; s >= 1; s--) { %>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio"
                   name="q2_<%= i+1 %>" value="<%= s %>"
                   <%= classResp.getQ2()[i] == s ? "checked" : "" %>
                   <%= canEdit ? "" : "disabled" %>>
            <label class="form-check-label"><%= s %></label>
          </div>
        <% } %>
      </div>
    <% } %>
    <div class="mb-3">
      <label class="form-label"><strong>좋았던 점</strong></label>
      <textarea class="form-control" name="opinion_good" rows="3" <%= canEdit ? "" : "disabled" %>><%= classResp.getOpinionGood() == null ? "" : classResp.getOpinionGood().trim() %></textarea>
    </div>
    <div class="mb-3">
      <label class="form-label"><strong>개선할 점</strong></label>
      <textarea class="form-control" name="opinion_improve" rows="3" <%= canEdit ? "" : "disabled" %>><%= classResp.getOpinionImprove() == null ? "" : classResp.getOpinionImprove().trim() %></textarea>
    </div>
<% } else if ("school".equals(surveyType)) { %>
    <div class="mb-3">
      <label class="form-label"><strong>Q1. 학교 시설에 대한 만족도는?</strong></label>
      <input class="form-control" type="text" value="<%= schoolResp.getSchoolQ1() %>" disabled>
    </div>
    <div class="mb-3">
      <label class="form-label"><strong>Q2. 본교에 재진학 의사가 있으신가요?</strong></label>
      <input class="form-control" type="text" value="<%= schoolResp.getSchoolQ2() %>" disabled>
    </div>
    <div class="mb-3">
      <label class="form-label"><strong>Q3. 복지 및 학생 지원은 충분하다고 생각하십니까?</strong></label>
      <input class="form-control" type="text" value="<%= schoolResp.getSchoolQ3() %>" disabled>
    </div>
    <div class="mb-3">
      <label class="form-label"><strong>Q4. 추천하고 싶은 학교인가요?</strong></label>
      <input class="form-control" type="text" value="<%= schoolResp.getSchoolQ4() %>" disabled>
    </div>
    <div class="mb-3">
      <label class="form-label"><strong>학교에 대해 좋았던 점</strong></label>
      <textarea class="form-control" rows="3" disabled><%= schoolResp.getOpinionGood() %></textarea>
    </div>
<% } %>
          <% if (canEdit && "class".equals(surveyType)) { %>
            <div class="text-center">
              <button type="submit" class="btn btn-primary btn-lg">수정 저장</button>
            </div>
          <% } %>
        </form>
      </div>
    </div>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
