package com.library.servlet;

import java.io.IOException;
import java.util.List;
import com.library.dao.Categoriesdao;
import com.library.dao.imp.CategoriesdaoImp;
import com.library.dto.Categories;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/ViewCategory")
public class ViewCategory extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		 Categoriesdao cdao = new CategoriesdaoImp();

		    List<Categories> ca = cdao.getallcategories();


		    req.setAttribute("categories", ca);
		    req.getRequestDispatcher("viewCategory.jsp").forward(req, resp);	       
    }
	 @Override
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        doGet(req, resp);
	    }
}
