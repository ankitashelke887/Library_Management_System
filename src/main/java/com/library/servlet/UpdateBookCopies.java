package com.library.servlet;

import java.io.IOException;

import com.library.dao.Bookcopiesdao;
import com.library.dao.imp.BookcopiesdaoImp;
import com.library.dto.BookCopies;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/UpdateBookCopies")
public class UpdateBookCopies extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Bookcopiesdao bdao = new BookcopiesdaoImp();
		
		BookCopies b = new BookCopies();
		
		b.setCopyId(Integer.parseInt(req.getParameter("copyId")));
		b.setBookId(Integer.parseInt(req.getParameter("bookId")));
		b.setLocation(req.getParameter("location"));
		b.setStatus(req.getParameter("status"));
		
		int i = bdao.updatebookcopies(b);
		
	    HttpSession session = req.getSession();
		    
	      if (i != 0) {
	    	    session.setAttribute("success", "Book Copy Updated Successfully!");
	    	} else {
	    	    session.setAttribute("error", "Failed to Update Book Copy.");
	    	}
	      
	      resp.sendRedirect("ViewBookCopies");
		
	}
	
	


}
