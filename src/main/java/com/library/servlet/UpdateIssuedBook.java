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


@WebServlet("/UpdateIssuedBook")
public class UpdateIssuedBook extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 
		 IssuedBooksdao dao = new IssuedBooksdaoImp();

	        IssuedBooks ib = new IssuedBooks();

	        ib.setIssueId(Integer.parseInt(req.getParameter("issueId")));
	        ib.setUserId(Integer.parseInt(req.getParameter("userId")));
	        ib.setCopyId(Integer.parseInt(req.getParameter("copyId")));
	        ib.setIssueDate(Date.valueOf(req.getParameter("issueDate")));
	        ib.setDueDate(Date.valueOf(req.getParameter("dueDate")));

	        // Set today's date as return date
	        Date returnDate = new Date(System.currentTimeMillis());
	        ib.setReturnDate(returnDate);

	        // Calculate fine
	        long diff = returnDate.getTime() - ib.getDueDate().getTime();
	        long lateDays = diff / (1000 * 60 * 60 * 24);

	        double fine = 0;
	        if (lateDays > 0) {
	            fine = lateDays * 10; // ₹10 per day
	        }

	        ib.setFineAmount(fine);
	        ib.setStatus("Returned");

	      int i = dao.updateibooks(ib);

	        if (i != 0) {
	            req.getSession().setAttribute("success", "Book Returned Successfully!");
	        } else {
	            req.getSession().setAttribute("error", "Failed to Return Book!");
	        }

	        resp.sendRedirect("ViewIssuedBook");
	}

}
