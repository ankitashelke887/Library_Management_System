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
import jakarta.servlet.http.HttpSession;


@WebServlet("/UpdatePublisher")
public class UpdatePublisher extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	   
		
		Publishersdao pdao = new PublishersdaoImp();
		
		Publishers p = new Publishers();
		
		    p.setPublisherId(Integer.parseInt(req.getParameter("publisherId")));
	        p.setpName(req.getParameter("pName"));
	        p.setpEmail(req.getParameter("pEmail"));
	        p.setpPhone(req.getParameter("pPhone"));
	        p.setpAddress(req.getParameter("pAddress"));
	        
	      int i = pdao.updatepublisher(p);
	      
	      HttpSession session = req.getSession();
	    
	      if (i != 0) {
	    	    session.setAttribute("success", "Publisher Updated Successfully!");
	    	} else {
	    	    session.setAttribute("error", "Failed to Update Publisher!");
	    	}
	      
	      resp.sendRedirect("ViewPublisher");
	}

}
