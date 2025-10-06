package com.uniquedeveloper.registeration;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.mysql.cj.Session;

/**
 * Servlet implementation class Login
 */
@WebServlet("/login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String uemail = request.getParameter("username");
		String upwd =request.getParameter("password");
		HttpSession session=request.getSession();
		RequestDispatcher dispatcher = null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn= DriverManager.getConnection("jdbc:mysql://localhost:3306/singnup_page?useSSL=false","root","123456");
			PreparedStatement pst =conn.prepareStatement("select * from users where uemail=? and upwd =?");
			pst.setString(1, uemail);
			pst.setString(2, upwd);
			
			ResultSet set = pst.executeQuery();
			if (set.next()) {
				session.setAttribute("name", set.getString("uname"));
				dispatcher= request.getRequestDispatcher("index.jsp");
				}
			else {
				request.setAttribute("Status", "failed");
				dispatcher = request.getRequestDispatcher("login.jsp");
			}
			dispatcher.forward(request, response);
		} catch (Exception e) {
			// TODO: handle exception
		}
		
		
//		// TODO Auto-generated method stub
//		doGet(request, response);
	}

}
