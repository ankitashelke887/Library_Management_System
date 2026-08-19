package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.imp.IssuedBooksdaoImp;
import com.library.dto.IssuedBooks;
import com.library.dto.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/ViewMyIssuedBook")
public class ViewMyIssuedBook extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);

	        if (session == null || session.getAttribute("user") == null) {
	            resp.sendRedirect("login.jsp");
	            return;
	        }
	        Users user = (Users) session.getAttribute("user");

	        IssuedBooksdaoImp dao = new IssuedBooksdaoImp();

	        List<IssuedBooks> issuedBooks = dao.getByUserId(user.getUserId());

	        req.setAttribute("issuedBooks", issuedBooks);
	        req.getRequestDispatcher("viewMyIssuedBook.jsp").forward(req, resp);
	}

}
