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
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateUser")
public class UpdateUser extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Userdao udao = new UserdaoImp();
		
		Users u = new Users();
		u.setUserId(Integer.parseInt(req.getParameter("userId")));
		u.setuName(req.getParameter("uName"));
		u.setEmail(req.getParameter("email"));
		u.setuPhone(req.getParameter("uPhone"));
		u.setAddress(req.getParameter("address"));
		u.setPassword(req.getParameter("password"));
		u.setRegisteredDate(LocalDate.now());
		
		int i = udao.updateuser(u);
		
	      HttpSession session = req.getSession();
		    
	      if (i != 0) {
	    	  session.setAttribute("success", "User Updated Successfully!");
	    	}
	      else {
	    	  session.setAttribute("error", "Failed to Update User..");
	    	}
	      resp.sendRedirect("ViewUser");
	}

}
