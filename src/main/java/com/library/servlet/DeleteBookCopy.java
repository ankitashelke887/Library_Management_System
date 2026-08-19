package com.library.servlet;

import java.io.IOException;

import com.library.dao.Bookcopiesdao;
import com.library.dao.imp.BookcopiesdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/DeleteBookCopy")
public class DeleteBookCopy extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Bookcopiesdao bdao = new BookcopiesdaoImp();
		
		Integer copyId = Integer.parseInt(req.getParameter("copyId"));
		
		int i = bdao.deletebookcopies(copyId);
		
		 HttpSession session = req.getSession();
	      if(i != 0) {
	            session.setAttribute( "success","Book Copy Deleted Successfully!");
	        }
	         else {
	            session.setAttribute("error","Failed to Delete Book Copy");
	         }
	         
	      resp.sendRedirect("ViewBookCopies");
		
		
		
	}

}
