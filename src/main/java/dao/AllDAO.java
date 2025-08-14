package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import dto.AllDTO;

public class AllDAO {
	private Connection getConnection() throws ClassNotFoundException, SQLException {   //DBMS 접속
		Class.forName("oracle.jdbc.driver.OracleDriver");
	    Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1522:xe", "scott", "tiger");
	    return conn;
	}
	
	public List<AllDTO> selectList() {
		List<AllDTO> list = new ArrayList<AllDTO>();
		Connection conn = null;
		Statement stmt = null;
		ResultSet rs = null;
		try {
		    conn = getConnection();
		    stmt = conn.createStatement();
		    rs = stmt.executeQuery("select e.empno, e.ename, e.job, e.mgr, e.hiredate, e.sal, e.comm, e.deptno, d.dname, d.loc\r\n"
		    		+ "  from emp e join dept d on (e.deptno = d.deptno)\r\n"
		    		+ " order by d.dname, e.empno");
		    while (rs.next()) {
		        int empno = rs.getInt("empno");
		        String ename = rs.getString("ename");
		    	String job = rs.getString("job");
		    	int mgr = rs.getInt("mgr");
		    	String hiredate = rs.getString("hiredate");
		    	int sal = rs.getInt("sal");
		    	int comm = rs.getInt("comm");
		    	int deptno = rs.getInt("deptno");
		    	String dname = rs.getString("dname");
		    	String loc = rs.getString("loc");
		        list.add(new AllDTO(empno, ename, job, mgr, hiredate, sal, comm, deptno, dname, loc));
		    }
		} catch (SQLException e) {
		    System.out.println("데이터베이스 오류: " + e.getMessage());
		} catch (ClassNotFoundException e) {
		    System.out.println("드라이버를 찾을 수 없습니다: " + e.getMessage());
		} finally {
		    try {
		        if (rs != null) rs.close();
		        if (stmt != null) stmt.close();
		        if (conn != null) conn.close();
		    } catch (SQLException e) {
		        System.out.println("리소스를 닫는 도중 오류 발생: " + e.getMessage());
		    }
		}
		return list;
	}
}
