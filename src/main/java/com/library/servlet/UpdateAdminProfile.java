package com.library.servlet;

import java.io.IOException;

import com.library.dao.Admindao;
import com.library.dao.imp.AdmindaoImp;
import com.library.dto.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/UpdateAdminProfile")
public class UpdateAdminProfile extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Admindao  adao = new AdmindaoImp();
		
		Admin a = new Admin();
		a.setAdminId(Integer.parseInt(req.getParameter("adminId")));
		a.setName(req.getParameter("name"));
		a.setEmail(req.getParameter("email"));
		a.setPhone(req.getParameter("phone"));
		a.setPassword(req.getParameter("password"));
		
		int i=adao.updateadmin(a);
		
		if(i > 0){
		    req.getSession().setAttribute("admin", a);  // session is created when admin logs in
		    req.getSession().setAttribute("success","Profile updated successfully.");
		    resp.sendRedirect("adminProfile.jsp");
		}else{
		    req.setAttribute("error", "Profile Update Failed");
		    req.getRequestDispatcher("adminProfile.jsp").forward(req, resp);

		}
		
	}

}
