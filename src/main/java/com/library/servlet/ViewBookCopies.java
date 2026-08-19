package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.Bookcopiesdao;
import com.library.dao.imp.BookcopiesdaoImp;
import com.library.dto.BookCopies;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/ViewBookCopies")
public class ViewBookCopies extends HttpServlet {
	
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
        Bookcopiesdao bdao = new BookcopiesdaoImp();
		
		List<BookCopies> bcli = bdao.getallbookcopies();
		
		req.setAttribute("bookcopies", bcli);
        req.getRequestDispatcher("viewBookCopies.jsp").forward(req, resp);
	}
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, 
	         IOException {
		
		  doGet(req, resp);
	}
	
	

}
