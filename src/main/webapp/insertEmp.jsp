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

<form action="insertE">
    <table>
        <tr>
            <th>사원번호</th>
            <td><input type="text" name="empno"  maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>사원이름</th>
            <td><input type="text" name="ename" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>직업</th>
            <td><input type="text" name="job" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>MGR</th>
            <td>
            	<select name="mgr" style="width:100%;">
                    <option value="">매니저를 선택하세요</option>
                    <c:forEach var="emp" items="${empList}">
                        <option value="${emp.mgr}">${emp.mgr}</option>
                    </c:forEach>
                </select>
            </td>
        </tr>
        <tr>
            <th>hiredate</th>
            <td><input type="text" name="hiredate" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>급여</th>
            <td><input type="text" name="sal" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>comm</th>
            <td><input type="text" name="comm" maxlength="20"
                       value="">
            </td>
        </tr>
        <tr>
            <th>부서번호</th>
            <td>
                <select name="deptno" style="width:100%;">
                    <option value="">부서를 선택하세요</option>
                    <c:forEach var="dept" items="${deptList}">
                        <option value="${dept.deptno}">${dept.deptno} - ${dept.dname}</option>
                    </c:forEach>
                </select>
            </td>
        </tr>
    </table>

    <br>
    <input type="submit" value="저장">
    <input type="button" value="취소" onclick="history.back()">
</form>
</body>
</html>