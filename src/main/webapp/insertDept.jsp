<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jspf" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>등록</h2>
    <style>
        table { width:680px; text-align:center; }
        th    { width:100px; background-color:cyan; }
        input[type=text], textarea { width:100%; }
    </style>

<form action="insertD">
    <table>
        <tr>
            <th>부서번호</th>
            <td><input type="text" name="deptno"  maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>부서이름</th>
            <td><input type="text" name="dname" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>지역</th>
            <td><input type="text" name="loc" maxlength="20"
                       value="">
            </td>
        </tr>
    </table>

    <br>
    <input type="submit" value="저장">
    <input type="button" value="취소" onclick="history.back()">
</form>
</body>
</html>