package com.library.servlet;

import java.io.IOException;

import com.library.dao.Authorsdao;
import com.library.dao.imp.AuthorsdaoImp;
import com.library.dto.Authors;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/AddAuthor")
public class AddAuthor extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Authorsdao adao = new AuthorsdaoImp();
		
		Authors a = new Authors();
		
		a.setAuthorName(req.getParameter("authorName"));
		a.setCountry(req.getParameter("country"));
		a.setEmail(req.getParameter("email"));
		a.setBio(req.getParameter("bio"));
		
	
	Authors existing = adao.getbyname(a.getAuthorName());

	if (existing == null) {
	int i = adao.addauthors(a);
	
	  if (i != 0) {
	    HttpSession session = req.getSession();

	    session.setAttribute("success","Author Added Successfully!");
	    resp.sendRedirect("ViewAuthor");

	   }
	    else {
		    req.setAttribute("error", "Failed to Add Author"); // when insertion fails (con = null or colna mismatch)
		    req.getRequestDispatcher("addAuthor.jsp").forward(req, resp);
	      }
	}
	else {
		req.setAttribute("error", "Author already exists!");
		req.getRequestDispatcher("addAuthor.jsp").forward(req, resp);
	}

	
	}
	
	
}


