package com.library.servlet;

import java.io.IOException;

import com.library.dao.Authorsdao;
import com.library.dao.imp.AuthorsdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/DeleteAuthor")
public class DeleteAuthor extends  HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Authorsdao adao = new AuthorsdaoImp();
		
		int authorId = Integer.parseInt(req.getParameter("authorId"));
		
	    int result = adao.deleteauthor(authorId);

	   
      HttpSession session = req.getSession();
	      if(result != 0) {
	            session.setAttribute( "success","Author Deleted Successfully!");
	        }
	         else {
                session.setAttribute("error","Failed to Delete Author!");
             }
	         
	      resp.sendRedirect("ViewAuthor");
	      
	}
	       

	         
	   
}
