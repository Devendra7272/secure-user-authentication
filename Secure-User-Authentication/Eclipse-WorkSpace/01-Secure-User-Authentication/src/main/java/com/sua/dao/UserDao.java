package com.sua.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

//import org.postgresql.util.PSQLException;

import com.sua.entites.User;
import com.sua.util.DBConnection;

public class UserDao 
{
	public boolean RegisterUser(String full_name,String email,String password,String role)
	{
		boolean status = false;
		
		PreparedStatement ps = null;
		Connection con = null;
		
		String sql = "INSERT INTO users (full_name, email, password, role) VALUES (?, ?, ?, ?)";
		
		try
		{
			con = DBConnection.getConnection();
			
			ps = con.prepareStatement(sql);
			ps.setString(1, full_name);
			ps.setString(2, email);
			ps.setString(3, password);
			ps.setString(4, role);
			
			int rows = ps.executeUpdate();
			
			if(rows>0)
			{
				status = true;
				//msg = "Register Succesfully !!!";
			}
			
		}
		/*catch(PSQLException p)
		{
			//msg = "Email Registered Already !!!";
		}*/
		catch(Exception e)
		{
			e.printStackTrace();
			//msg = "Something Went Wrong Please Try Again Later !!!";
		}
		finally
		{
			try
			{
				con.close();
				ps.close();
			}
			catch(Exception ie)
			{
				ie.printStackTrace();
				//msg = "problem While Closing !!!";
			}
		}
		
		return status;
	}
	
	
	public User validateUser(String email,String password)
	{
		
		Connection con = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		String sql = "SELECT * FROM users WHERE email=? AND password=?";
		
		User user = null;
		
		try
		{
			con = DBConnection.getConnection();
			
			ps = con.prepareStatement(sql);
			ps.setString(1, email);
			ps.setString(2, password);
			
			rs = ps.executeQuery();
			
			if(rs.next())
			{
				user = new User();
				user.setFull_name(rs.getString("full_name"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setRole(rs.getString("role"));
			}
			
		}
		catch(Exception e)
		{
			System.out.println("Validate Users");
			e.printStackTrace();
		}
		
		return user;
	}
}
