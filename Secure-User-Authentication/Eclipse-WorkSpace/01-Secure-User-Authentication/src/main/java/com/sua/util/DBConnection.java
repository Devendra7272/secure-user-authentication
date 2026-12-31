package com.sua.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection 
{
	public static Connection getConnection()
	{
		Connection con = null;
		
		//configuration details
		final String DB_DRIVER = "org.postgresql.Driver";
		final String DB_URL = "jdbc:postgresql://localhost:5432/sua_db";
		final String DB_USER = "darshan";
		final String DB_PWD = "darshan";
		
		try
		{
			Class.forName(DB_DRIVER);
			
			con = DriverManager.getConnection(DB_URL,DB_USER,DB_PWD);
	
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		
		return con;
	}
}
