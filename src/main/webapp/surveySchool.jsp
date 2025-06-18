<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>학교 설문조사</title>
  <meta name="viewport" content="width=device-width, initial-scale=1"> <!-- 모바일 뷰포트 필수 -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: #f8f9fa;
    }
    .card {
      margin-top: 30px;
      box-shadow: 0 2px 8px rgba(0,0,0,0.08);
      border-radius: 18px;
      padding: 10px 0 0 0;
    }
    .form-label, .form-check-label {
      font-size: 1.06rem;
    }
    .btn-primary {
      font-size: 1.18rem;
      padding: 0.7rem;
      border-radius: 12px;
    }
    @media (max-width: 600px) {
      .card { margin-top: 8px; }
      h2 { font-size: 1.32rem; }
      .form-label, .form-check-label { font-size: 0.99rem; }
      .btn-primary { font-size: 1.05rem; padding: 0.55rem; }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="card mx-auto" style="max-width: 500px;">
    <div class="card-body">
      <h2 class="text-center mb-4">학교 설문조사</h2>
      <form action="surveySubmit" method="post">
        <input type="hidden" name="survey_type" value="school">

 
        <div class="mb-3">
          <label class="form-label">Q1. 학교 시설에 대한 만족도는?</label>
          <div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q1" id="school_q1_5" value="5" required><label class="form-check-label" for="school_q1_5">매우 만족</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q1" id="school_q1_4" value="4"><label class="form-check-label" for="school_q1_4">만족</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q1" id="school_q1_3" value="3"><label class="form-check-label" for="school_q1_3">보통</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q1" id="school_q1_2" value="2"><label class="form-check-label" for="school_q1_2">불만족</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q1" id="school_q1_1" value="1"><label class="form-check-label" for="school_q1_1">매우 불만족</label></div>
          </div>
        </div>


        <div class="mb-3">
          <label class="form-label">Q2. 본교에 재진학 의사가 있으신가요?</label>
          <div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q2" id="school_q2_5" value="5" required><label class="form-check-label" for="school_q2_5">예</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q2" id="school_q2_1" value="1"><label class="form-check-label" for="school_q2_1">아니오</label></div>
          </div>
        </div>


        <div class="mb-3">
          <label class="form-label">Q3. 복지 및 학생 지원은 충분하다고 생각하십니까?</label>
          <div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q3" id="school_q3_5" value="5" required><label class="form-check-label" for="school_q3_5">충분하다</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q3" id="school_q3_3" value="3"><label class="form-check-label" for="school_q3_3">보통이다</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q3" id="school_q3_1" value="1"><label class="form-check-label" for="school_q3_1">부족하다</label></div>
          </div>
        </div>


        <div class="mb-3">
          <label class="form-label">Q4. 추천하고 싶은 학교인가요?</label>
          <div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q4" id="school_q4_5" value="5" required><label class="form-check-label" for="school_q4_5">예</label></div>
            <div class="form-check"><input class="form-check-input" type="radio" name="school_q4" id="school_q4_1" value="1"><label class="form-check-label" for="school_q4_1">아니오</label></div>
          </div>
        </div>


        <div class="mb-3">
          <label class="form-label" for="opinion_good">학교에 대해 좋았던 점(선택)</label>
          <textarea class="form-control" id="opinion_good" name="opinion_good" rows="2"></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">제출</button>
        
  </div>
</div>
</body>
</html>
