<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="survey.model.SurveyResponse" %>
<%
    SurveyResponse my = (SurveyResponse) request.getAttribute("myResponse");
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
  <title>내 강의평가 설문 확인/수정</title>
  <meta name="viewport" content="width=device-width, initial-scale=1"> 
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .card {
      margin-top: 32px;
      margin-bottom: 32px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.07);
      border-radius: 18px;
      padding: 8px 0 0 0;
    }
    h2 { font-weight: 600; }
    h5 { margin-top: 28px; margin-bottom: 18px; font-weight: 500;}
    .form-label, .form-check-label { font-size: 1.07rem; }
    .form-check-inline {
      min-width: 46px;
      margin-right: 10px;
      margin-bottom: 5px;
    }
    .question-block {
      background: #f2f5fa;
      border-radius: 11px;
      padding: 10px 12px;
      margin-bottom: 13px;
    }
    .btn-primary {
      font-size: 1.14rem;
      padding: 0.7rem;
      border-radius: 12px;
    }
    .alert-info, .alert-danger {
      font-size: 0.97rem;
      padding: 8px 12px;
      margin-top: 10px;
    }
    @media (max-width: 600px) {
      .card { margin-top: 10px; margin-bottom: 10px;}
      h2 { font-size: 1.19rem; }
      h5 { font-size: 1.08rem; }
      .form-label, .form-check-label { font-size: 1.00rem; }
      .btn-primary { font-size: 1.02rem; padding: 0.52rem; }
      .question-block { padding: 8px 7px; }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="card mx-auto" style="max-width: 580px;">
    <div class="card-body">
      <h2 class="text-center mb-3">내 강의평가 설문 응답</h2>
      <% if (error != null) { %>
        <div class="alert alert-danger"><%= error %></div>
      <% } %>
      <form action="mySurvey?type=class" method="post">
        <div class="mb-3">
          <label class="form-label">이름</label>
          <input type="text" class="form-control" value="<%= my.getName() %>" readonly>
        </div>
        <div class="mb-3">
          <label class="form-label">학번</label>
          <input type="text" class="form-control" value="<%= my.getStudentId() %>" readonly>
        </div>
        <h5 class="mt-4">1. 강의 중심 문항</h5>
        <%
          String[] q1 = {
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
          for (int i = 0; i < q1.length; i++) {
        %>
        <div class="question-block">
          <label class="form-label"><%= (i+1) %>. <%= q1[i] %></label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="q1_<%= (i+1) %>"
                       id="q1_<%= (i+1) %>_<%= v %>"
                       value="<%= v %>"
                       <%= my.getQ1()[i] == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="q1_<%= (i+1) %>_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <% } %>
        <h5 class="mt-4">2. 교수 중심 문항</h5>
        <%
          String[] q2 = {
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
          for (int i = 0; i < q2.length; i++) {
        %>
        <div class="question-block">
          <label class="form-label"><%= (i+1) %>. <%= q2[i] %></label>
          <div>
            <% for (int v = 1; v <= 5; v++) { %>
              <div class="form-check form-check-inline">
                <input class="form-check-input"
                       type="radio"
                       name="q2_<%= (i+1) %>"
                       id="q2_<%= (i+1) %>_<%= v %>"
                       value="<%= v %>"
                       <%= my.getQ2()[i] == v ? "checked" : "" %>
                       <%= canEdit ? "" : "disabled" %> required>
                <label class="form-check-label" for="q2_<%= (i+1) %>_<%= v %>"><%= v %></label>
              </div>
            <% } %>
          </div>
        </div>
        <% } %>
        <div class="mb-3">
          <label class="form-label">본 수업의 좋은 점</label>
          <textarea class="form-control" name="opinion_good" rows="2" <%= canEdit ? "" : "readonly" %>><%= my.getOpinionGood() %></textarea>
        </div>
        <div class="mb-3">
          <label class="form-label">수업과 관련하여 개선할 점</label>
          <textarea class="form-control" name="opinion_improve" rows="2" <%= canEdit ? "" : "readonly" %>><%= my.getOpinionImprove() %></textarea>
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
