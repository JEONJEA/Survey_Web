<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="survey.dao.SurveyDAO" %>
<%@ page import="survey.model.SurveyResponse" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.util.List" %>

<%
    SurveyDAO dao = new SurveyDAO();
    DecimalFormat df = new DecimalFormat("0.00"); // 항상 소수점 둘째자리까지
    List<SurveyResponse> classList = dao.getAllResponses("class");
    double[] classAvg = dao.getAverageScores("class");
    List<SurveyResponse> schoolList = dao.getAllResponses("school");
    double[] schoolAvg = dao.getSchoolAverageScores();
%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>관리자 페이지 - 설문 응답 목록 & 통계</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background: #f8f9fa; padding: 20px; }
    .card { margin: 2em auto; max-width: 1200px; }
    .table-responsive { overflow-x: auto; }
    h5 { margin-bottom: 1em; }
    /* 평균행 강조 */
    .avg-row th, .avg-row td {
      font-weight: bold;
      background: #f0f3fa;
      font-size: 1.04em;
      text-align: center;
      vertical-align: middle;
    }
    .overall-avg-row th {
      background: #e7eaf6;
      font-size: 1.08em;
      text-align: center;
    }
  </style>
</head>
<body>
	<div class="container">
		<div class="card mb-5">
			<div class="card-header bg-primary text-white">
				<h5 class="mb-0">수업 설문 응답 목록</h5>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-striped table-bordered text-center align-middle">
						<thead class="table-light">
							<tr>
								<th>이름</th>
								<th>학번</th>
								<% for (int i = 1; i <= 9; i++) { %>
									<th>질문1_<%=i%></th>
								<% } %>
								<% for (int i = 1; i <= 14; i++) { %>
									<th>질문2_<%=i%></th>
								<% } %>
								<th>좋았던 점</th>
								<th>개선할 점</th>
							</tr>
						</thead>
						<tbody>
							<% for (SurveyResponse r : classList) { %>
								<tr>
									<td><%=r.getName()%></td>
									<td><%=r.getStudentId()%></td>
									<% for (int i = 0; i < 9; i++) { %>
										<td><%=r.getQ1()[i]%></td>
									<% } %>
									<% for (int i = 0; i < 14; i++) { %>
										<td><%=r.getQ2()[i]%></td>
									<% } %>
									<td class="text-start"><%=r.getOpinionGood()%></td>
									<td class="text-start"><%=r.getOpinionImprove()%></td>
								</tr>
							<% } %>
						</tbody>
						<tfoot>
							<tr class="avg-row">
								<th colspan="2">평균 점수</th>
								<% for (int i = 0; i < 9; i++) { %>
									<th><%=df.format(classAvg[i])%></th>
								<% } %>
								<% for (int i = 0; i < 14; i++) { %>
									<th><%=df.format(classAvg[9 + i])%></th>
								<% } %>
								<th colspan="2"></th>
							</tr>
							<tr class="overall-avg-row">
								<th colspan="2">전체 평균</th>
								<th colspan="23"><%=df.format(classAvg[23])%></th>
								<th colspan="2"></th>
							</tr>
						</tfoot>
					</table>
				</div>
			</div>
		</div>

		<div class="card">
			<div class="card-header bg-success text-white">
				<h5 class="mb-0">학교 설문 응답 목록</h5>
			</div>
			<div class="card-body">
				<div class="table-responsive">
					<table class="table table-striped table-bordered text-center align-middle">
						<thead class="table-light">
							<tr>
								<th>이름</th>
								<th>학번</th>
								<th>질문1</th>
								<th>질문2</th>
								<th>질문3</th>
								<th>질문4</th>
								<th>의견</th>
							</tr>
						</thead>
						<tbody>
							<% for (SurveyResponse r : schoolList) { %>
								<tr>
									<td><%=r.getName()%></td>
									<td><%=r.getStudentId()%></td>
									<td><%=r.getSchoolQ1()%></td>
									<td><%=r.getSchoolQ2()%></td>
									<td><%=r.getSchoolQ3()%></td>
									<td><%=r.getSchoolQ4()%></td>
									<td class="text-start"><%=r.getOpinionGood()%></td>
								</tr>
							<% } %>
						</tbody>
						<tfoot>
							<tr class="avg-row">
								<th colspan="2">평균 점수</th>
								<th><%=df.format(schoolAvg[0])%></th>
								<th><%=df.format(schoolAvg[1])%></th>
								<th><%=df.format(schoolAvg[2])%></th>
								<th><%=df.format(schoolAvg[3])%></th>
								<th></th>
							</tr>
							<tr class="overall-avg-row">
								<th colspan="2">전체 평균</th>
								<th colspan="4"><%=df.format(schoolAvg[4])%></th>
								<th></th>
							</tr>
						</tfoot>
					</table>
				</div>
			</div>
		</div>

	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
