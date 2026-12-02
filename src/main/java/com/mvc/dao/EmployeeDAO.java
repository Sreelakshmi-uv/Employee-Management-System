package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.mvc.model.Employee;

public class EmployeeDAO {
	//Add Employee
	public boolean addEmployee(Employee employee) {
		boolean status=false;
		String sql="INSERT INTO employee (emp_name,emp_dept,emp_salary) VALUES (?,?,?)";
		
		try {
			Connection conn=DBConnection.getConnection();
			PreparedStatement pstmt=conn.prepareStatement(sql);
			pstmt.setString(1, employee.getEmpName());
			pstmt.setString(2, employee.getEmpDept());
			pstmt.setDouble(3, employee.getEmpSalary());
			int rowsAffected=pstmt.executeUpdate();
			if(rowsAffected>1) {
				status=true;
			}
			pstmt.close();
			conn.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	public List<Employee> getAllEmployees(){
		List<Employee> list=new ArrayList<>();
		String sql="SELECT * FROM employee";
		try {
			Connection conn=DBConnection.getConnection();
			PreparedStatement pstmt=conn.prepareStatement(sql);
			ResultSet rs=pstmt.executeQuery();
			while(rs.next()) {
				Employee e=new Employee(rs.getInt(1),rs.getString(2),rs.getString(3),rs.getDouble(4));
				list.add(e);
			}
			rs.close();
			pstmt.close();
			conn.close();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;	
	}
	public Employee getEmployeeById(int empId) {
		String sql="SELECT * FROM employee WHERE emp_id=?";
		try {
			Connection conn=DBConnection.getConnection();
			PreparedStatement pstmt=conn.prepareStatement(sql);
			pstmt.setInt(1, empId);
			ResultSet rs=pstmt.executeQuery();
			if(rs.next()) {
				Employee emp=new Employee(rs.getInt(1),rs.getString(2),rs.getString(3),rs.getDouble(4));
				return emp;
			}
			rs.close();
			pstmt.close();
			conn.close();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}
	public boolean updateEmployee(Employee employee) {
		String sql="UPDATE employee SET emp_name=?,emp_dept=?,emp_salary=? WHERE emp_id=?";
		try {
			Connection conn=DBConnection.getConnection();
			PreparedStatement pstmt=conn.prepareStatement(sql);
			pstmt.setString(1, employee.getEmpName());
			pstmt.setString(2, employee.getEmpDept());
			pstmt.setDouble(3, employee.getEmpSalary());
			pstmt.setInt(4, employee.getEmpId());
			int rowsAffected=pstmt.executeUpdate();
			if(rowsAffected>0) {
				return true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
	public boolean deleteEmployee(int empId) {
		String sql="DELETE FROM employee WHERE emp_id=?";
		try {
			Connection conn=DBConnection.getConnection();
			PreparedStatement pstmt=conn.prepareStatement(sql);
			pstmt.setInt(1, empId);
			int rowsAffected=pstmt.executeUpdate();
			if(rowsAffected>0) {
				return true;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
