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

@WebServlet("/ViewBook")
public class ViewBook extends HttpServlet {
	
   @Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	   
	   Booksdao bdao = new BooksdaoImp();
		List<Books> bookli = bdao.getallbooks();
	
		
		req.setAttribute("books", bookli);
		req.getRequestDispatcher("viewBook.jsp").forward(req, resp);
	}
   
   @Override
   protected void doPost(HttpServletRequest req, HttpServletResponse resp)
           throws ServletException, IOException {

       doGet(req, resp);
   }
		

}
