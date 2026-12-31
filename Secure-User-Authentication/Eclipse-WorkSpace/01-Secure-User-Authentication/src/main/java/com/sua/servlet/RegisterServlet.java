package com.sua.servlet;

import java.io.IOException;

import com.sua.dao.UserDao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
 

@WebServlet({ "/RegisterServlet", "/register" })
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		RequestDispatcher rd = request.getRequestDispatcher("./Register.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		response.setContentType("text/html");
		String msg = "";
		
		
		String full_name = request.getParameter("name");
		String email = request.getParameter("email");
		String role = request.getParameter("role");
		String password = request.getParameter("pwd");
		
		UserDao dao = new UserDao();
		boolean status = dao.RegisterUser(full_name, email, password, role);
		
		if(status)
		{
			RequestDispatcher rd = request.getRequestDispatcher("./Login.jsp");
			rd.forward(request, response);
		}
		else
		{
			// this is only reason of faluire of user registration bcz we already put restriction on every input field in register.jsp using script
			msg = "Email Already Exist !!!";
			request.setAttribute("errorMsg", msg);
			RequestDispatcher rd = request.getRequestDispatcher("./Register.jsp");
			rd.forward(request, response);
		}
	}

}
