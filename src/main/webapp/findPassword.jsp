<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>비밀번호 찾기</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
.card {
	margin-top: 60px;
	border-radius: 14px;
}
</style>
</head>
<body class="bg-light">
	<div class="container">
		<div class="row justify-content-center">
			<div class="col-md-6">
				<div class="card shadow-lg">
					<div class="card-header bg-primary text-white text-center">
						<h4>비밀번호 찾기</h4>
					</div>
					<div class="card-body">
						<form action="findPassword" method="post">
							<div class="mb-3">
								<label for="studentId" class="form-label">학번</label> <input
									type="text" class="form-control" id="studentId"
									name="studentId" required>
							</div>
							<div class="mb-3">
								<label for="email" class="form-label">이메일</label> <input
									type="email" class="form-control" id="email" name="email"
									required>
							</div>
							<button type="submit" class="btn btn-primary w-100">비밀번호
								찾기</button>
						</form>
						<%
						if (request.getAttribute("result") != null) {
						%>
						<div class="alert alert-success text-center mt-4" role="alert">
							<%=request.getAttribute("result")%>
						</div>
						<%
						}
						%>
						<%
						if (request.getAttribute("errorMsg") != null) {
						%>
						<div class="alert alert-danger text-center mt-4" role="alert">
							<%=request.getAttribute("errorMsg")%>
						</div>
						<%
						}
						%>

						<div class="d-grid mt-3">
  			  				<a href="login.jsp" class="btn btn-outline-primary">로그인 페이지로 이동</a>
							</div>

					</div>
				</div>
			</div>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
