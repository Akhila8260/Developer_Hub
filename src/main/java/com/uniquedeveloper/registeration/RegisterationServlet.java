package com.uniquedeveloper.registeration;

import java.io.IOException;
import java.io.ObjectInputFilter.Status;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;		
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RegisterationServlet
 */
@WebServlet("/Register")
public class RegisterationServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String uname = request.getParameter("name");
		String uemail = request.getParameter("email");
		String upwd =request.getParameter("pass");
		String umobile = request.getParameter("contact");
		
		RequestDispatcher dispatcher=null;
		Connection connection=null;
		
		
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/singnup_page?useSSL=false","root","123456");
			PreparedStatement pStatement =connection.prepareStatement("insert into users(uname,uemail,upwd,umobile) values(?,?,?,?)");
			pStatement.setString(1, uname);
			pStatement.setString(2, uemail);
			pStatement.setString(3, upwd);
			pStatement.setString(4, umobile);
			
			int rowcount = pStatement.executeUpdate();
			dispatcher = request.getRequestDispatcher("registration.jsp");
			
			if (rowcount >0) {
				request.setAttribute("Status", "success");
				}
			else {
				request.setAttribute("Status", "failed");
			}
			dispatcher.forward(request, response);
		} catch (Exception e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		finally {
			try {
				if (connection != null) {
		            connection.close();
		        }
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
//		PrintWriter writer = response.getWriter();
//		writer.print(uname);
//		writer.print(uemail);
//		writer.print(upwd);
//		writer.print(umobile);
		
		
//		PrintWriter out = response.getWriter();
//		out.print("working");
		
		
		// TODO Auto-generated method stub
//		doGet(request, response);
	}

}
