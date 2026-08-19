package com.library.servlet;

import java.io.IOException;

import com.library.dao.Publishersdao;
import com.library.dao.imp.PublishersdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/DeletePublisher")
public class DeletePublisher extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		Publishersdao pdao = new PublishersdaoImp();
		
		int publisherId = Integer.parseInt(req.getParameter("publisherId"));
		
	  int i = pdao.deletepublisher(publisherId);
	  
		
	  HttpSession session = req.getSession();
      if(i != 0) {
            session.setAttribute( "success","Publisher Deleted Successfully!");
        }
         else {
            session.setAttribute("error","Failed to Delete Publisher!");
         }
         
      resp.sendRedirect("ViewPublisher");
      
}

  
	

}
