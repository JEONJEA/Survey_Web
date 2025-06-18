<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%
String studentId = (String) session.getAttribute("student_id");
String name = (String) session.getAttribute("name");
if (studentId == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>기말 강의평가 설문지</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; }
    .card { margin-top: 30px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
    @media (max-width: 600px) {
      .card { margin-top: 10px; }
      h1, h3, .h4, .h5 { font-size: 1.1em; }
      .btn { font-size: 1em; padding: .5em 1em; }
      .table th, .table td { font-size: .93em; padding: 6px; }
    }
  </style>
</head>

<body>
  <div class="container">
    <div class="card">
      <div class="card-header bg-primary text-white text-center">
        <h1 class="h4">기말 강의평가 설문지</h1>
      </div>
      <div class="card-body">
        <p class="text-center">이 설문은 강의 개선에 활용되며, 응답은 비공개로 처리됩니다.</p>

        <form action="${pageContext.request.contextPath}/submitSurvey" method="post">

          <input type="hidden" name="survey_type" value="class">
          <input type="hidden" name="name" value="<%=name%>">
          <input type="hidden" name="studentId" value="<%=studentId%>">

          <h3 class="mt-4">1. 강의 중심</h3>
          <div>
          <table class="table table-bordered text-center align-middle">
            <thead class="table-light">
              <tr>
                <th rowspan="2">구분</th>
                <th rowspan="2">평가 항목</th>
                <th colspan="5">점수</th>
              </tr>
              <tr>
                <th>⑤</th><th>④</th><th>③</th><th>②</th><th>①</th>
              </tr>
            </thead>
            <tbody>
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
              <tr>
                <td>문항 <%= (i + 1) %></td>
                <td class="text-start"><%= q1[i] %></td>
                <% for (int score = 5; score >= 1; score--) { %>
                  <td><input type="radio" name="q1_<%= (i + 1) %>" value="<%= score %>" required></td>
                <% } %>
              </tr>
              <% } %>
            </tbody>
          </table>
          </div>

          <h3 class="mt-5">2. 교수 중심</h3>
          <table class="table table-bordered text-center align-middle">
            <thead class="table-light">
              <tr>
                <th rowspan="2">구분</th>
                <th rowspan="2">평가 항목</th>
                <th colspan="5">점수</th>
              </tr>
              <tr>
                <th>⑤</th><th>④</th><th>③</th><th>②</th><th>①</th>
              </tr>
            </thead>
            <tbody>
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
              <tr>
                <td>문항 <%= (i + 1) %></td>
                <td class="text-start"><%= q2[i] %></td>
                <% for (int score = 5; score >= 1; score--) { %>
                  <td><input type="radio" name="q2_<%= (i + 1) %>" value="<%= score %>" required></td>
                <% } %>
              </tr>
              <% } %>
            </tbody>
          </table>

          <div class="mb-3 mt-4">
  			<label for="opinionGood" class="form-label fw-semibold">1. 본 수업의 좋은 점은 무엇입니까?</label>
  			<textarea name="opinion_good" id="opinionGood" class="form-control" rows="3"></textarea>
			</div>
			<div class="mb-4">
  			<label for="opinionImprove" class="form-label fw-semibold">2. 수업과 관련하여 개선할 점은 무엇입니까?</label>
  			<textarea name="opinion_improve" id="opinionImprove" class="form-control" rows="3"></textarea>
			</div>

          <div class="d-grid gap-2 d-md-flex justify-content-md-center mt-3">
  			<button type="submit" class="btn btn-primary btn-lg px-5">제출하기</button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
