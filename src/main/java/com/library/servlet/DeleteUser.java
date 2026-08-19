package com.library.servlet;

import java.io.IOException;

import com.library.dao.Userdao;
import com.library.dao.imp.UserdaoImp;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/DeleteUser")
public class DeleteUser extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		int userId = Integer.parseInt(req.getParameter("userId"));

        Userdao udao = new UserdaoImp();

        int i = udao.deleteuser(userId);

        HttpSession session = req.getSession();

        if (i != 0) {
            session.setAttribute("success", "User Deleted Successfully!");
          } 
        else {
            session.setAttribute("error", "Failed to Delete User!");
        }

        resp.sendRedirect("ViewUser");
	}

        
    

}
