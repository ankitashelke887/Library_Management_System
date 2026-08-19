package com.library.servlet;

import java.io.IOException;

import com.library.dao.Categoriesdao;
import com.library.dao.imp.CategoriesdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/DeleteCategory")
public class DeleteCategory extends HttpServlet {

	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		 Categoriesdao cdao = new CategoriesdaoImp();

	        int id = Integer.parseInt(req.getParameter("categoryId"));
	        int result = cdao.deletecategory(id);
	        
	        HttpSession session = req.getSession();
		      if(result != 0) {
		            session.setAttribute( "success","Category Deleted Successfully!");
		        }
		         else {
	                session.setAttribute("error","Failed to Delete Category!");
	             }
		         
		      resp.sendRedirect("ViewCategory");
		      
		}

	
}
