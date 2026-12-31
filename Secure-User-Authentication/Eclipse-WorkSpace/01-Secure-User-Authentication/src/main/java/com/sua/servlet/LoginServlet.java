package com.sua.servlet;

import java.io.IOException;

import com.sua.dao.UserDao;
import com.sua.entites.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet({ "/LoginServlet", "/Login" })
public class LoginServlet extends HttpServlet 
{
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		RequestDispatcher rd = request.getRequestDispatcher("./Login.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		response.setContentType("text/html");
		User user = new User();
		String msg = "";
		
		//taking input came from jsp
		String email = request.getParameter("email");
		String password = request.getParameter("pwd");
		
		//sending input dao to check user exist
		UserDao userDao = new UserDao();
		user = userDao.validateUser(email, password);
		
		if(user!=null)
		{
			request.setAttribute("userObj", user);
			RequestDispatcher rd = request.getRequestDispatcher("./Home.jsp");
			rd.forward(request, response);
		}
		else
		{
			msg = "Invalid Crendentials !!!";
			request.setAttribute("errorMsg", msg);
			RequestDispatcher rd = request.getRequestDispatcher("./Login.jsp");
			rd.forward(request,response);
		}
	}

}
