package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.IssuedBooksdao;
import com.library.dao.imp.IssuedBooksdaoImp;
import com.library.dto.IssuedBooks;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/ViewIssuedBook")
public class ViewIssuedBook extends HttpServlet{
	
     @Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
	IssuedBooksdao idao = new IssuedBooksdaoImp();
	
    List<IssuedBooks> ibli = idao.getallibooks();
    
    req.setAttribute("issuedBooks", ibli);
	req.getRequestDispatcher("viewIssuedBook.jsp").forward(req, resp);
	}
	
	
	 @Override
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        doGet(req, resp);
	    }
	

}
