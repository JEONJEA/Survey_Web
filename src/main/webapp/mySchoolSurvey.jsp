<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="survey.model.SchoolSurveyResponse" %>
<%
    SchoolSurveyResponse my = (SchoolSurveyResponse) request.getAttribute("mySchoolResponse");
    Boolean canEdit = (Boolean) request.getAttribute("canEdit");
    String surveyType = (String) request.getAttribute("surveyType");
    String error = (String) request.getAttribute("error");
    if (my == null) {
        response.sendRedirect("surveyList.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>내 학교 설문 확인/수정</title>
  <meta name="viewport" content="width=device-width, initial-scale=1"> 
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .card {
      margin-top: 32px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.07);
      border-radius: 18px;
      padding: 8px 0 0 0;
    }
    h2 { font-weight: 600; }
    .form-label, .form-check-label { font-size: 1.08rem; }
    .form-check-inline {
      min-width: 56px;
      margin-right: 7px;
      margin-bottom: 5px;
    }
    .btn-primary {
      font-size: 1.15rem;
      padding: 0.68rem;
      border-radius: 11px;
    }
    .alert-info, .alert-danger {
      font-size: 0.97rem;
      padding: 8px 12px;
      margin-top: 10px;
    }
    @media (max-width: 600px) {
      .card { margin-top: 10px; }
      h2 { font-size: 1.27rem; }
      .form-label, .form-check-label { font-size: 1.01rem; }
      .btn-primary { font-size: 1.03rem; padding: 0.54rem; }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="card mx-auto" style="max-width: 500px;">
    <div class="card-body">
      <h2 class="text-center mb-4">내 학교 설문 응답</h2>
      <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
      <% } %>
      <form action="mySurvey?type=school" method="post">
        <div class="mb-3">
          <label class="form-label">이름</label>
          <input type="text" class="form-control" value="<%= my.getName() %>" readonly>
        </div>
        <div class="mb-3">
          <label class="form-label">학번</label>
          <input type="text" class="form-control" value="<%= my.getStudentId() %>" readonly>
        </div>
        <div class="mb-3">
          <label class="form-label">Q1. 학교 시설에 대한 만족도는?</label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="school_q1"
                       id="school_q1_<%= v %>"
                       value="<%= v %>"
                       <%= my.getSchoolQ1() == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="school_q1_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">Q2. 본교에 재진학 의사가 있으신가요?</label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="school_q2"
                       id="school_q2_<%= v %>"
                       value="<%= v %>"
                       <%= my.getSchoolQ2() == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="school_q2_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">Q3. 복지 및 학생 지원은 충분하다고 생각하십니까?</label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="school_q3"
                       id="school_q3_<%= v %>"
                       value="<%= v %>"
                       <%= my.getSchoolQ3() == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="school_q3_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">Q4. 추천하고 싶은 학교인가요?</label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="school_q4"
                       id="school_q4_<%= v %>"
                       value="<%= v %>"
                       <%= my.getSchoolQ4() == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="school_q4_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <div class="mb-3">
          <label class="form-label">학교에 대해 좋았던 점</label>
          <textarea class="form-control" name="opinion_good" rows="2" <%= canEdit ? "" : "readonly" %>><%= my.getOpinionGood() %></textarea>
        </div>
        <% if (canEdit) { %>
          <button type="submit" class="btn btn-primary w-100">수정 저장</button>
        <% } else { %>
          <div class="alert alert-info">응답 수정 가능 시간이 지났습니다.</div>
        <% } %>
      </form>
      <div class="text-center mt-3">
            <a href="surveySelect.jsp" class="btn btn-outline-secondary w-100">설문 선택 화면으로 이동</a>
        </div>
    </div>
  </div>
</div>
</body>
</html>
