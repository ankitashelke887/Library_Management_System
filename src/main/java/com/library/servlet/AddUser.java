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


@WebServlet("/AddUser")
public class AddUser extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Userdao udao = new UserdaoImp();
		
		Users u = new Users();
		u.setuName(req.getParameter("name"));
		u.setEmail(req.getParameter("email"));
		u.setuPhone(req.getParameter("phone"));
		u.setAddress(req.getParameter("address"));
		u.setPassword(req.getParameter("password"));
		u.setRegisteredDate(LocalDate.now());	
		
		int i = udao.adduser(u);
		
		if(i != 0) {
			req.setAttribute("success", "User added Successfully!");
			req.getRequestDispatcher("ViewUser").forward(req, resp);	
		}
		
		else {
			req.setAttribute("error", "Failed to add Users");
			req.getRequestDispatcher("addUser.jsp").forward(req, resp);
		}

		
	}
}


