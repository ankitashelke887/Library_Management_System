package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.Publishersdao;
import com.library.dao.imp.PublishersdaoImp;
import com.library.dto.Publishers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/ViewPublisher")
public class ViewPublisher extends HttpServlet {
	
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
      
		Publishersdao pdao = new PublishersdaoImp();
		
		
		List<Publishers> publisher = pdao.getallpublishers();
		
		req.setAttribute("publishers", publisher);
		req.getRequestDispatcher("viewPublisher.jsp").forward(req, resp);
	}
	
	 @Override
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        doGet(req, resp);
	    }

}
