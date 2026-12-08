<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Quiz</title>

<style>

body {
     margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;

    display: flex;
    justify-content: center;
    align-items: center;
}

.quiz-box {
    width: 600px;
    background: white;
    border-radius: 20px;
    padding: 40px;
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
}

.question {
    font-size: 22px;
    font-weight: bold;
    color: #222;
    margin-bottom: 25px;
}

.option {
     background: #f5f6fa;
    border: 2px solid #e1e1e1;
    border-radius: 10px;
    padding: 14px;
    margin: 12px 0;
    font-size: 18px;
    cursor: pointer;
    transition: 0.3s;
}
.option:hover {
    background: #eeeeff;
    border-color: #667eea;
}

.option input {
    margin-right: 12px;
    transform: scale(1.2);
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 14px;
    border: none;
    border-radius: 10px;
    background: #667eea;
    color: white;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #5568d9;
    transform: translateY(-2px);
}

.score {
    margin-top: 30px;
    font-size: 20px;
}

button {
    margin-top: 25px;
    padding: 8px 20px;
}

</style>

</head>

<body>

<div class="quiz-box">

    <h1 style="text-align:center;">QUIZ</h1>

    <hr>

<%

    // Question exists
    if (request.getAttribute("question") != null) {

%>

    <div class="question">

        <b>Q${questionNumber}.</b>

        ${question.question}

    </div>


    <form method="POST"
          action="${pageContext.request.contextPath}/answer">

        <div class="option">

            <input type="radio"
                   name="answer"
                   value="op1"
                   required>

            ${question.op1}

        </div>


        <div class="option">

            <input type="radio"
                   name="answer"
                   value="op2">

            ${question.op2}

        </div>


        <div class="option">

            <input type="radio"
                   name="answer"
                   value="op3">

            ${question.op3}

        </div>


        <button type="submit">
            Answer
        </button>

    </form>


    <div class="score">

        <b>Your Score: ${score}</b>

    </div>


<%

    } else {

%>

    <!-- QUIZ COMPLETED -->

    <h2 style="text-align:center;">
        Quiz Completed!
    </h2>

    <div class="score" style="text-align:center;">

        <b>
            Your Final Score:
            ${score} / ${totalQuestions}
        </b>

    </div>

<%

    }

%>

</div>

</body>

</html>