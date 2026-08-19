package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.Booksdao;
import com.library.dao.imp.BooksdaoImp;
import com.library.dto.Books;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/SearchBook")
public class SearchBook extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String search = req.getParameter("search");

        Booksdao dao = new BooksdaoImp();

        List<Books> books = dao.searchBooks(search);

        req.setAttribute("books", books);

        req.getRequestDispatcher("browseBooks.jsp").forward(req, resp);
	}

}
