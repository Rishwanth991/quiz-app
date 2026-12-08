<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib prefix="frm" uri="http://www.springframework.org/tags/form" %>

<h2>Add Question</h2>

<h1 style="text-align:center">NEW QUESTION DETAILS</h1>

<hr/>

<frm:form method="POST"
          modelAttribute="question"
          action="${pageContext.request.contextPath}/addquestion">

    <p style="text-align:center">

        <label>Question</label>
        <frm:input path="question"/>

        <br><br>

        <label>Option 1</label>
        <frm:input path="op1"/>

        <br><br>

        <label>Option 2</label>
        <frm:input path="op2"/>

        <br><br>

        <label>Option 3</label>
        <frm:input path="op3"/>

        <br><br>

        <label>Correct Answer</label>

        <frm:select path="correctanswer">
            <frm:option value="">-- Select --</frm:option>
            <frm:option value="op1">Option 1</frm:option>
            <frm:option value="op2">Option 2</frm:option>
            <frm:option value="op3">Option 3</frm:option>
        </frm:select>

        <br><br>

        <input type="submit" value="Addquestion"/>

    </p>

</frm:form>