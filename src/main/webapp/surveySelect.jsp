<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%
    String name = (String) session.getAttribute("name");
    String ctx = request.getContextPath(); 
    if (name == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>설문 선택</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
  <div class="container mt-5">
    <div class="row justify-content-center">
      <div class="col-md-6">
        <div class="card shadow-lg">
          <div class="card-header bg-success text-white text-center">
            <h4>설문을 선택하세요</h4>
          </div>
          <div class="card-body text-center">
            <p><strong><%= name %></strong>님, 진행할 설문을 선택하세요.</p>


            <form action="<%= ctx %>/checkSurvey" method="post" style="margin-bottom: 1em;">
              <input type="hidden" name="survey_id" value="class">
              <button type="submit" class="btn btn-primary btn-lg w-100">수업 설문</button>
            </form>


            <form action="<%= ctx %>/checkSurvey" method="post">
              <input type="hidden" name="survey_id" value="school">
              <button type="submit" class="btn btn-secondary btn-lg w-100">학교 설문</button>
            </form>
                      
            
            <form action="<%= ctx %>/logout" method="post" style="margin-top: 2em;">
    			<button type="submit" class="btn btn-danger btn-lg w-100">로그아웃</button>
			</form>

          </div>
        </div>
      </div>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
