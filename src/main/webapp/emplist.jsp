<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jspf" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
  .header-container { 
    display: flex; 
    justify-content: space-between; 
    align-items: center; 
    margin-bottom: 20px; 
    width: 680px; 
  }
  .search-container { 
    display: flex; 
    align-items: center; 
    gap: 10px; 
  }
  .search-input { 
    padding: 5px; 
    border: 1px solid #ccc; 
    border-radius: 3px; 
  }
  .search-button { 
    padding: 5px 10px; 
    background-color: #007bff; 
    color: white; 
    border: none; 
    border-radius: 3px; 
    cursor: pointer; 
  }
  .search-button:hover { 
    background-color: #0056b3; 
  }
</style>

<div class="header-container">
    <h2>emp list</h2>
    <div class="search-container">
        <form action="empDetail" method="get">
            <input type="text" class="search-input" name="keyword" placeholder="사원이름 검색" 
                   value="${param.keyword}" style="width: 200px;">
            <button type="submit" class="search-button">검색</button>
        </form>
    </div>
</div>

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
        <th class="empno"    >사원번호    </th>
        <th class="ename"  >사원이름    </th>
        <th class="job" >직업  </th>
        <th class="mgr">MGR  </th>
        <th class="hiredate">hiredate  </th>
        <th class="sal">급여 </th>
        <th class="comm">comm  </th>
        <th class="deptno">부서번호</th>
    </tr>
<c:forEach var="dto" items="${list}">
	<tr>
        <td><a href="updateEmp?empno=${dto.empno}">${dto.empno}</a></td>
        <td>${dto.ename}</td>
        <td>${dto.job}</td>
        <td>${dto.mgr}</td>
        <td>${dto.hiredate}</td>
        <td>${dto.sal}</td>
        <td>${dto.comm}</td>
        <td>${dto.deptno}</td>
        <td><button type="button" onclick="location.href='empdelete?empno=${dto.empno}' ">삭제</button></td>
    </tr>
</c:forEach>
</table>
<button type="button" onclick="location.href='insertEmp'">등록</button>
</body>
</html>