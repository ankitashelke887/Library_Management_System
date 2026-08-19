package com.library.servlet;

import java.io.IOException;


import com.library.dao.Publishersdao;
import com.library.dao.imp.PublishersdaoImp;
import com.library.dto.Publishers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/AddPublisher")
public class AddPublisher extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Publishersdao pdao = new PublishersdaoImp();
		
		Publishers p = new Publishers();
		
		p.setpName(req.getParameter("name"));
		p.setpEmail(req.getParameter("email"));
		p.setpPhone(req.getParameter("phone"));
		p.setpAddress(req.getParameter("address"));
		
		int i=pdao.addpublisher(p);
		
		if(i != 0) {
			req.setAttribute("success", "Publisher added Successfully!");
			req.getRequestDispatcher("ViewPublisher").forward(req, resp);	
		}
		
		else {
			req.setAttribute("error", "Failed to add Publisher");
			req.getRequestDispatcher("addPublisher.jsp").forward(req, resp);
		}
	}

}
