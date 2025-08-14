package Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.AllDAO;
import dao.DeptDAO;
import dao.EmpDAO;
import dto.AllDTO;
import dto.DeptDTO;
import dto.EmpDTO;

/**
 * Servlet implementation class Control
 */
@WebServlet("/")
public class Control extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Control() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String view = null;
		String uri = request.getRequestURI();
		String conPath = request.getContextPath();
		String com = uri.substring(conPath.length());
		
		if (com.equals("/list") || com.equals("/")) {
			AllDAO dao = new AllDAO();
			List<AllDTO> list = dao.selectList();
			request.setAttribute("list", list);
			view = "list.jsp";
		} else if (com.equals("/emplist")) {
			EmpDAO dao = new EmpDAO();
			List<EmpDTO> list = dao.selectList();
			request.setAttribute("list", list);
			view = "emplist.jsp";
		} else if (com.equals("/deptlist")) {
			DeptDAO dao = new DeptDAO();
			List<DeptDTO> list = dao.selectList();
			request.setAttribute("list", list);
			view = "deptlist.jsp";
		} else if (com.equals("/empdelete")) {
			String empno = request.getParameter("empno");
			EmpDAO dao = new EmpDAO();
			dao.deleteOne(empno);
			view = "redirect:emplist";
		} else if (com.equals("/deptdelete")) {
			String deptno = request.getParameter("deptno");
			DeptDAO dao = new DeptDAO();
			dao.deleteOne(deptno);
			view = "redirect:deptlist";
		} else if (com.equals("/insertEmp")) {
			EmpDAO dao = new EmpDAO();
			List<EmpDTO> emplist = dao.selectList();
			request.setAttribute("empList", emplist);
			DeptDAO deptDao = new DeptDAO();
			List<DeptDTO> deptList = deptDao.selectList();
			request.setAttribute("deptList", deptList);
			view = "insertEmp.jsp";
		} else if (com.equals("/insertDept")) {
			view = "redirect:insertDept.jsp";
		} else if (com.equals("/insertE")) {
			int empno = Integer.parseInt(request.getParameter("empno"));
			String ename = request.getParameter("ename");
			String job = request.getParameter("job");
			int mgr = Integer.parseInt(request.getParameter("mgr"));
			String hiredate = request.getParameter("hiredate");
			int sal = Integer.parseInt(request.getParameter("sal"));
			int comm = Integer.parseInt(request.getParameter("comm"));
			int deptno = Integer.parseInt(request.getParameter("deptno"));
			EmpDAO dao = new EmpDAO();
			EmpDTO dto = new EmpDTO(empno, ename, job, mgr, hiredate, sal, comm, deptno);
			dao.insertOne(dto);
			view = "redirect:emplist";
		} else if (com.equals("/insertD")) {
			int deptno = Integer.parseInt(request.getParameter("deptno"));
			String dname = request.getParameter("dname");
			String loc = request.getParameter("loc");
			DeptDAO dao = new DeptDAO();
			dao.insertOne(new DeptDTO(deptno, dname, loc));
			view = "redirect:deptlist";
		} else if (com.equals("/updateEmp")) {
			EmpDAO empdao = new EmpDAO();
			List<EmpDTO> emplist = empdao.selectList();
			request.setAttribute("empList", emplist);
			String empno = request.getParameter("empno");
			EmpDAO dao = new EmpDAO();
			EmpDTO dto = dao.selectOne(empno);
			request.setAttribute("dto", dto);
			view = "updateEmp.jsp";
		} else if (com.equals("/updateDept")) {
			String deptno = request.getParameter("deptno");
			DeptDAO dao = new DeptDAO();
			DeptDTO dto = dao.selectOne(deptno);
			request.setAttribute("dto", dto);
			view = "updateDept.jsp";
		} else if (com.equals("/updateE")) {
			int empno = Integer.parseInt(request.getParameter("empno"));
			String ename = request.getParameter("ename");
			String job = request.getParameter("job");
			int mgr = Integer.parseInt(request.getParameter("mgr"));
			String hiredate = request.getParameter("hiredate");
			int sal = Integer.parseInt(request.getParameter("sal"));
			int comm = Integer.parseInt(request.getParameter("comm"));
			int deptno = Integer.parseInt(request.getParameter("deptno"));
			EmpDAO dao = new EmpDAO();
			dao.updateOne(new EmpDTO(empno, ename, job, mgr, hiredate, sal, comm, deptno));
			view = "redirect:emplist";
		} else if (com.equals("/updateD")) {
			int deptno = Integer.parseInt(request.getParameter("deptno"));
			String dname = request.getParameter("dname");
			String loc = request.getParameter("loc");
			DeptDAO dao = new DeptDAO();
			dao.updateOne(new DeptDTO(deptno, dname, loc));
			view = "redirect:deptlist";
		} else if (com.equals("/empDetail")) {
			String keyword = request.getParameter("keyword");
			EmpDAO dao = new EmpDAO();
			EmpDTO dto = dao.searchByName(keyword);
			request.setAttribute("dto", dto);
			view = "empDetail.jsp";
		}
		
		if (view.startsWith("redirect:")) {
			response.sendRedirect(view.substring(9));
		} else {
			request.getRequestDispatcher(view).forward(request, response);
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
