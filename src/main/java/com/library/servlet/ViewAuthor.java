package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.Authorsdao;
import com.library.dao.imp.AuthorsdaoImp;
import com.library.dto.Authors;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/ViewAuthor")
public class ViewAuthor extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Authorsdao adao = new AuthorsdaoImp();
		
		   List<Authors> auList =  adao.getallauthors();
		   

		   req.setAttribute("authors", auList);
		   req.getRequestDispatcher("viewAuthor.jsp").forward(req, resp);
	}
		
		
	

}
