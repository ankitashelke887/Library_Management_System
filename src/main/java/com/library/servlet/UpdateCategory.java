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
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateCategory")
public class UpdateCategory extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		Categoriesdao cdao = new CategoriesdaoImp();

		Categories c = new Categories();

		c.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
		c.setcName(req.getParameter("cName"));
		c.setDescription(req.getParameter("description"));

		int i = cdao.updatecategory(c);

		 HttpSession session = req.getSession();
	      if(i != 0) {
	            session.setAttribute( "success","Category Updated Successfully!");
	        }
	         else {
               session.setAttribute("error","Failed to Update Category!");
            }
	         
	      resp.sendRedirect("ViewCategory");

	}

}
