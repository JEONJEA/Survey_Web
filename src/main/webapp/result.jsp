<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>설문 완료</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #f2f2f2;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }
    .box {
      background-color: #fff;
      padding: 2.5rem 2rem;
      border-radius: 18px;
      max-width: 600px;
      width: 100%;
      box-shadow: 0 0 20px rgba(0,0,0,0.11);
      margin: 0 auto;
      text-align: center;
    }
    h1 {
      color: #37b24d;
      margin-bottom: 1.5rem;
      font-size: 2.1rem;
      font-weight: 700;
      letter-spacing: -1px;
      line-height: 1.3;
    }
    p {
      margin-bottom: 1.1rem;
      color: #444;
      font-size: 1.1rem;
    }
    a {
      text-decoration: none;
      color: #1976d2;
      font-weight: 600;
      font-size: 1.05rem;
      transition: color 0.15s;
    }
    a:hover {
      color: #145296;
      text-decoration: underline;
    }
    @media (max-width: 576px) {
      .box {
        padding: 1.2rem 0.7rem;
        max-width: 98vw;
      }
      h1 { font-size: 1.25rem; }
      p { font-size: 0.98rem; }
    }
  </style>
</head>
<body>
  <div class="box">
    <h1>설문이<br>정상적으로 제출되었습니다.</h1>
    <p>참여해 주셔서 감사합니다.</p>
    <p><a href="surveySelect.jsp">처음으로 돌아가기</a></p>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
