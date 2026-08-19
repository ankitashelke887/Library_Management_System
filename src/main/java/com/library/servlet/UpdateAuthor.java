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


@WebServlet("/UpdateAuthor")
public class UpdateAuthor extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Authorsdao adao=new AuthorsdaoImp();
		Authors a = new Authors();
		
		a.setAuthorId(Integer.parseInt(req.getParameter("authorId")));
		a.setAuthorName(req.getParameter("authorName"));
		a.setBio(req.getParameter("bio"));
		a.setCountry(req.getParameter("country"));
		a.setEmail(req.getParameter("email"));
		
		int i= adao.updateauthor(a);
		if(i != 0){
			HttpSession session = req.getSession();
			session.setAttribute("success", "Author Updated Successfully!");
			resp.sendRedirect("ViewAuthor");
		}
		else {
			HttpSession session = req.getSession();
			session.setAttribute("error", "Failed to Update Author!");
			resp.sendRedirect("ViewAuthor");
		}
		
	}

}
