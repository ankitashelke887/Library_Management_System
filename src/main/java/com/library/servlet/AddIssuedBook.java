package com.library.servlet;

import java.io.IOException;
import java.sql.Date;

import com.library.dao.IssuedBooksdao;
import com.library.dao.imp.IssuedBooksdaoImp;
import com.library.dto.IssuedBooks;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/AddIssuedBook")
public class AddIssuedBook extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		IssuedBooksdao idao = new IssuedBooksdaoImp();
		
		IssuedBooks ib = new IssuedBooks();
		
		ib.setUserId(Integer.parseInt(req.getParameter("userId")));
	    ib.setCopyId(Integer.parseInt(req.getParameter("copyId")));
	    ib.setIssueDate(Date.valueOf(req.getParameter("issueDate")));
	    ib.setDueDate(Date.valueOf(req.getParameter("dueDate")));
	    ib.setReturnDate(null);
	    ib.setStatus(req.getParameter("status"));
	    ib.setFineAmount(0.0);
	    
	    IssuedBooks existing = idao.getByCopyid(ib.getCopyId());

	    if (existing != null) {
	        req.setAttribute("error", "This book copy is already issued.");
	        req.getRequestDispatcher("addIssuedBook.jsp").forward(req, resp);
	        return;
	    }
	    
	   int i = idao.addissuedbook(ib);
	   
	  if(i != 0) {
		    req.getSession().setAttribute("success", "Issued Book added Successfully!");
		    resp.sendRedirect("ViewIssuedBook");
		}
		else {
		    req.setAttribute("error", "Failed to add Issued Book!");
		    req.getRequestDispatcher("addIssuedBook.jsp").forward(req, resp);
		}

	        
	}

}
