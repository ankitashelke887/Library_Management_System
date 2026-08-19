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

@WebServlet("/update")
public class UserProfileUpdate extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Userdao udao = new UserdaoImp();
		HttpSession session=req.getSession();
		Users u=(Users)session.getAttribute("user");
		
		u.setuName(req.getParameter("uName"));
		u.setuPhone(req.getParameter("uPhone"));
		u.setAddress(req.getParameter("address"));
		u.setEmail(req.getParameter("email"));
		u.setPassword(req.getParameter("password"));
		
		
		int i=udao.updateuser(u);
		
		if(i > 0) {
			
			    session.setAttribute("user", u);
			    session.setAttribute("success", "Profile updated successfully!");
			    resp.sendRedirect("userdashboard.jsp");
			
		}
		
		else {
			req.setAttribute("error", "User not found!");
			req.getRequestDispatcher("userProfile.jsp").forward(req, resp);
		}
		
		
	}

}
