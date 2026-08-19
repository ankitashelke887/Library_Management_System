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


@WebServlet("/AddBookCopy")
public class AddBookCopies extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Bookcopiesdao bdao = new BookcopiesdaoImp();
		
		BookCopies b = new BookCopies();
		
		b.setBookId(Integer.parseInt(req.getParameter("bookId")));
		b.setLocation(req.getParameter("location"));
		b.setStatus(req.getParameter("status"));
		
		int i = bdao.addbookcopies(b);
		
		if(i!=0) {
			req.setAttribute("success", "BookCopy Added Successfully1");
			req.getRequestDispatcher("ViewBookCopies").forward(req, resp);
		}
		else {
			req.setAttribute("error", "Failed to add BookCopy");
			req.getRequestDispatcher("addBookCopy.jsp").forward(req, resp);
		}
	}
	
}
