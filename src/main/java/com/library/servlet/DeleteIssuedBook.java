package com.library.servlet;

import java.io.IOException;

import com.library.dao.IssuedBooksdao;
import com.library.dao.imp.IssuedBooksdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/DeleteIssuedBook")
public class DeleteIssuedBook extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		 int issueId = Integer.parseInt(req.getParameter("issueId"));

	        IssuedBooksdao dao = new IssuedBooksdaoImp();

	        int i = dao.deleteibooks(issueId);

	        HttpSession session = req.getSession();
	        if (i != 0) {
	            req.getSession().setAttribute("success", "Issued Book Deleted Successfully!");
	        } else {
	            req.getSession().setAttribute("error", "Failed to Delete Issued Book!");
	        }

	        resp.sendRedirect("ViewIssuedBook");
	}

}
