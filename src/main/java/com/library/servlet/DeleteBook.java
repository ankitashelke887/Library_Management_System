package com.library.servlet;

import java.io.IOException;

import com.library.dao.Booksdao;
import com.library.dao.imp.BooksdaoImp;
import com.library.dto.Books;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/DeleteBook")
public class DeleteBook extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Booksdao bdao = new BooksdaoImp();
		Books b = new Books();
		 
		Integer id=(Integer.parseInt(req.getParameter("bookId")));
		
		bdao.deletebook(id);
		
		    req.setAttribute("success", "Book deleted successfully!");
	        req.setAttribute("books", bdao.getallbooks());         
	        req.getRequestDispatcher("viewBook.jsp").forward(req, resp);
	}
		
	
	
	
}
