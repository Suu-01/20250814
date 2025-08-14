<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jspf" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>dept list</h2>
<style>
  .board-table     { width:680px; text-align:center; }
  .board-table th  { background-color:cyan; }
  .board-table .num      { width: 80px; }
  .board-table .title    { width:230px; }
  .board-table .writer   { width:100px; }
  .board-table .regtime  { width:180px; }
  .board-table a:link    { text-decoration:none; color:blue; }
  .board-table a:visited { text-decoration:none; color:gray; }
  .board-table a:hover   { text-decoration:none; color:red;  }
</style>
<table class="board-table">
    <tr>
        <th class="deptno">부서번호</th>
        <th class="dname">부서이름</th>
        <th class="loc">지역</th>
    </tr>
<c:forEach var="dto" items="${list}">
	<tr>
        <td><a href="updateDept?deptno=${dto.deptno}">${dto.deptno}</a></td>
        <td>${dto.dname}</td>
        <td>${dto.loc}</td>
        <td><button type="button" onclick="location.href='deptdelete?deptno=${dto.deptno}' ">삭제</button></td>
    </tr>
</c:forEach>
</table>
<button type="button" onclick="location.href='insertDept'">등록</button>
</body>
</html>