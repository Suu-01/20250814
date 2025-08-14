<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jspf" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>사원 정보</h2>
<style>
  .detail-table { width:680px; text-align:center; }
  .detail-table th { background-color:cyan; width:100px; }
  .detail-table td { padding:10px; background-color:#f5f5f5; }
</style>

<table class="detail-table">
    <tr>
        <th>사원번호</th>
        <td>${dto.empno}</td>
    </tr>
    <tr>
        <th>사원이름</th>
        <td>${dto.ename}</td>
    </tr>
    <tr>
        <th>직업</th>
        <td>${dto.job}</td>
    </tr>
    <tr>
        <th>MGR</th>
        <td>${dto.mgr}</td>
    </tr>
    <tr>
        <th>입사일</th>
        <td>${dto.hiredate}</td>
    </tr>
    <tr>
        <th>급여</th>
        <td>${dto.sal}</td>
    </tr>
    <tr>
        <th>커미션</th>
        <td>${dto.comm}</td>
    </tr>
    <tr>
        <th>부서번호</th>
        <td>${dto.deptno}</td>
    </tr>
</table>

<br>
<button type="button" onclick="location.href='emplist'">목록으로</button>
<button type="button" onclick="location.href='updateEmp?empno=${dto.empno}'">수정</button>
<button type="button" onclick="location.href='empdelete?empno=${dto.empno}'">삭제</button>
</body>
</html>
