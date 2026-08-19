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
import jakarta.servlet.http.HttpSession;


@WebServlet("/AddBook")
public class AddBook extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Booksdao bdao = new BooksdaoImp();
		Books b = new Books();
		
		
		b.setTitle(req.getParameter("bookName"));
		b.setAuthorId(Integer.parseInt(req.getParameter("authorId")));
		b.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
		b.setPublisherId(Integer.parseInt(req.getParameter("publishId")));
		b.setPublishYear(Integer.parseInt(req.getParameter("publishYear")));
		b.setLanguage(req.getParameter("language"));
		b.setPrice(Double.parseDouble(req.getParameter("price")));
		
		int i=bdao.addbook(b);
		

		if(i > 0){
		    req.setAttribute("success","Book added successfully!");
		    req.setAttribute("books", bdao.getallbooks());
		    req.getRequestDispatcher("viewBook.jsp").forward(req, resp);
		}
		else{
		    req.setAttribute("error","Failed to add book!");
		    req.getRequestDispatcher("addBook.jsp").forward(req, resp);
		}
	
	}

}
