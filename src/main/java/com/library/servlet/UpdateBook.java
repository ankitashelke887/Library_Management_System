package com.library.servlet;

import java.io.IOException;

import com.library.dao.Booksdao;
import com.library.dao.imp.BooksdaoImp;
import com.library.dto.Books;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UpdateBook")
public class UpdateBook extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Booksdao bdao = new BooksdaoImp();

        Books b = new Books();

        // getting book id
        b.setBookId(Integer.parseInt(req.getParameter("bookId")));


        // getting updated values
        b.setTitle(req.getParameter("title"));
        b.setAuthorId(Integer.parseInt(req.getParameter("authorId")));
        b.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
        b.setPublisherId(Integer.parseInt(req.getParameter("publisherId")));
        b.setPublishYear(Integer.parseInt(req.getParameter("publishYear")));
        b.setLanguage(req.getParameter("language"));
        b.setPrice(Double.parseDouble(req.getParameter("price")));
       

        int i = bdao.updatebook(b);
        HttpSession session = req.getSession();
	    
	      if (i != 0) {
	    	    session.setAttribute("success", "Books Updated Successfully!");
	    	} else {
	    	    session.setAttribute("error", "Failed to Update Books");
	    	}
	      
	      resp.sendRedirect("ViewBook");
	}

}
