<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8" />
<title>로그인</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
.card {
	margin-top: 40px;
	border-radius: 14px;
}

.btn+.btn, .btn+form {
	margin-top: 10px;
}
</style>
</head>
<body class="bg-light">
	<div class="container mt-5">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card shadow-lg">
					<div class="card-header bg-primary text-white text-center">
						<h4>강의평가 시스템 로그인</h4>
					</div>
					<div class="card-body">
						<%
						String error = (String) request.getAttribute("error");
						%>
						<%
						if (error != null) {
						%>
						<div class="alert alert-danger text-center" role="alert">
							<%=error%>
						</div>
						<%
						}
						%>
						<form action="${pageContext.request.contextPath}/login"
							method="post">
							<div class="mb-3">
								<label for="studentId" class="form-label">학번</label> <input
									type="text" class="form-control" id="studentId"
									name="studentId" placeholder="학번" required pattern="\d+"
									title="학번은 숫자만 입력하세요.">
							</div>
							<div class="mb-3">
								<label for="password" class="form-label">비밀번호</label> <input
									type="password" class="form-control" id="password"
									name="password" placeholder="비밀번호" required>
							</div>
							<button type="submit" class="btn btn-primary w-100">로그인</button>
						</form>
						<form action="findPassword.jsp" method="get">
							<button type="submit" class="btn btn-primary w-100 mt-3">비밀번호찾기</button>
						</form>
						<a href="register.jsp" class="btn btn-success w-100 mt-3">회원가입</a>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
