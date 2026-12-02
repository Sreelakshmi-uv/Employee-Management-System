package com.mvc.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.mvc.dao.EmployeeDAO;
import com.mvc.model.Employee;

@WebServlet("/EditEmployeeServlet")
public class EditEmployeeServlet extends HttpServlet{
	private static final long serialVersionUID=1L;
	private EmployeeDAO dao;
	@Override
	public void init() throws ServletException{
		dao=new EmployeeDAO();
	}
	@Override
	protected void doGet(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException{
		int id=Integer.parseInt(request.getParameter("id"));
		Employee employee=dao.getEmployeeById(id);
		request.setAttribute("employee",employee);
		request.getRequestDispatcher("editEmployee.jsp").forward(request, response);
	}
}
