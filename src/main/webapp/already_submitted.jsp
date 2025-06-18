<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
	String name = (String) session.getAttribute("name");
	if (name == null) {
		response.sendRedirect("login.jsp");
		return;
	}
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>이미 제출됨</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f8f9fa;
}

.card {
	margin: 80px auto;
	max-width: 600px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.btn-group {
	margin-top: 20px;
}
</style>
</head>
<body>
	<div class="container">
		<div class="card text-center">
			<div class="card-body">
				<h3 class="text-danger">이미 설문을 제출하셨습니다.</h3>
				<p class="mb-4">중복 제출은 허용되지 않습니다.</p>
				<div class="btn-group" role="group">
					<%
					String type = request.getParameter("type");

					if (type == null) {
						out.println("<div class='alert alert-warning'>내 응답 종류(type)가 전달되지 않았습니다. 강의평가(class)로 이동합니다.</div>");
						type = "class";
					}
					%>
					<a href="<%=request.getContextPath()%>/mySurvey?type=<%=type%>"
						class="btn btn-primary"> 내 응답 보기/수정 </a>
					<!-- 내 화면으로 이동 -->
					<a href="<%=request.getContextPath()%>/login"
						class="btn btn-outline-danger"> 로그아웃 </a>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
		
	</script>
</body>
</html>
