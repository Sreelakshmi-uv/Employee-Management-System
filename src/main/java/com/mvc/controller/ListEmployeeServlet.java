package com.mvc.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mvc.dao.EmployeeDAO;
import com.mvc.model.Employee;

@WebServlet("/ListEmployeeServlet")
public class ListEmployeeServlet extends HttpServlet{
	private static final long serialVersionUID=1L;
	private EmployeeDAO dao;
	
	@Override
	public void init() throws ServletException {
		dao=new EmployeeDAO();
	}
	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Get all employees
		List<Employee> employees=dao.getAllEmployees();
		//Send employees to jsp
		request.setAttribute("employees",employees);
		//Open employeeList.jsp
		request.getRequestDispatcher("employeeList.jsp").forward(request,response);
	}
}
