package com.library.servlet;

import java.io.IOException;

import com.library.dao.Categoriesdao;
import com.library.dao.imp.CategoriesdaoImp;
import com.library.dto.Categories;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/AddCategory")
public class AddCategory extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		Categoriesdao cdao = new CategoriesdaoImp();
		Categories c = new Categories();
		
		c.setcName(req.getParameter("categoryName"));
		c.setDescription(req.getParameter("description"));
		
		int i=cdao.addcategory(c);
		
		if(i!=0) {
			 resp.sendRedirect("ViewCategory?msg=Category Added Successfully");
		}
		else {
			req.setAttribute("error", "Failed to add Category");
			req.getRequestDispatcher("addCategory.jsp").forward(req, resp);
		}
		
		
		
	}

}
