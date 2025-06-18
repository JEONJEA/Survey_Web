<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="survey.dao.MemberDAO" %>
<%@ page import="survey.model.Member" %>
<%
    String msg = null;
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String studentId = request.getParameter("student_id");
        String password = request.getParameter("password");
        String email = request.getParameter("email");

        MemberDAO dao = new MemberDAO();
        if (dao.exists(studentId)) {
            msg = "이미 사용 중인 학번입니다.";
        } else {
            Member m = new Member();
            m.setName(name);
            m.setStudentId(studentId);
            m.setPassword(password); 
            m.setEmail(email);
            if (dao.insert(m)) {
                msg = "회원가입 완료! <a href='login.jsp' class='btn btn-link'>로그인하기</a>";
            } else {
                msg = "회원가입 실패(DB 오류)";
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>회원가입</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg">
                <div class="card-header bg-success text-white text-center">
                    <h4>회원가입</h4>
                </div>
                <div class="card-body">
                    <% if (msg != null) { %>
                        <div class="alert <%= msg.contains("완료") ? "alert-success" : "alert-danger" %> text-center">
                            <%= msg %>
                        </div>
                    <% } %>
                    <form method="post">
                        <div class="mb-3">
                            <label for="name" class="form-label">이름</label>
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                        <div class="mb-3">
                            <label for="student_id" class="form-label">학번(ID)</label>
                            <input type="text" class="form-control" id="student_id" name="student_id" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">비밀번호</label>
                            <input type="password" class="form-control" id="password" name="password" required>
                        </div>
                        <div class="mb-3">
        					<label for="email" class="form-label">이메일</label>
        					<input type="email" class="form-control" id="email" name="email" required>
    					</div>
                        <button type="submit" class="btn btn-success w-100">가입하기</button>
                    </form>
                </div>
                <div class="card-footer text-center">
                    <a href="login.jsp" class="btn btn-link">이미 계정이 있으신가요? 로그인</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
