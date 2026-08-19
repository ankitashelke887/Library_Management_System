package com.library.servlet;

import java.io.IOException;
import java.time.LocalDate;

import com.library.dao.Userdao;
import com.library.dao.imp.UserdaoImp;
import com.library.dto.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class UserRegister extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Userdao udao= new UserdaoImp();
		Users u = new Users();
		
		u.setuName(req.getParameter("name"));
		u.setuPhone(req.getParameter("phone"));
		u.setAddress(req.getParameter("address"));
		u.setEmail(req.getParameter("email"));
		u.setRegisteredDate(LocalDate.now());
		
		if(req.getParameter("password").equals(req.getParameter("confirm"))) {
			u.setPassword(req.getParameter("password"));
			udao.adduser(u);
			req.setAttribute("success", "User Account Created Successfully!");
			req.getRequestDispatcher("login.jsp").forward(req, resp);
		}
		
		else {
			req.setAttribute("error", "Failed to create account!");
			req.getRequestDispatcher("register.jsp").forward(req, resp);
		}
		
	}

}
