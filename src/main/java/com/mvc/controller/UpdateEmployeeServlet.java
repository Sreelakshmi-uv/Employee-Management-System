package com.mvc.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mvc.dao.EmployeeDAO;
import com.mvc.model.Employee;

@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet{
	private static final long serialVersionUID=1L;
	private EmployeeDAO dao;
	@Override
	public void init() throws ServletException {
		dao=new EmployeeDAO();
	}
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		//get employee id
		int id=Integer.parseInt(request.getParameter("empId"));
		
		//get  updated values
		String name=request.getParameter("empName");
		String department=request.getParameter("empDept");
		double salary=Double.parseDouble(request.getParameter("empSalary"));
		
		Employee employee=new Employee(id,name,department,salary);
		
		dao.updateEmployee(employee);
		
		response.sendRedirect("ListEmployeeServlet");
		
	}
}
