<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jspf" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>change</h2>
	<style>
        table { width:680px; text-align:center; }
        th    { width:100px; background-color:cyan; }
        input[type=text], textarea { width:100%; }
    </style>
</head>
<body>
<form action="updateD">
    <table>
		<tr>
            <th>부서번호</th>
            <td><input type="text" name="deptno"  maxlength="20"
                       value="${dto.deptno }">
            </td>
        </tr>
        <tr>
            <th>부서이름</th>
            <td><input type="text" name="dname" maxlength="20"
                       value="${dto.dname }">
            </td>
        </tr>
        <tr>
            <th>지역</th>
            <td><input type="text" name="loc" maxlength="20"
                       value="${dto.loc }">
            </td>
        </tr>
</table>

    <br>
    <input type="hidden" name="deptno" value="${dto.deptno }>"/>
    <input type="submit" value="수정">
    <input type="button" value="취소" onclick="history.back()">
</form>
</body>
</html>