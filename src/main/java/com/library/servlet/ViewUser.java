package com.library.servlet;

import java.io.IOException;
import java.util.List;

import com.library.dao.Userdao;
import com.library.dao.imp.UserdaoImp;
import com.library.dto.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewUser")
public class ViewUser extends HttpServlet {
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 Userdao udao = new UserdaoImp();

	        List<Users> users = udao.getallusers();

	        req.setAttribute("users", users);
	        req.getRequestDispatcher("viewUser.jsp").forward(req, resp);
	}
	
	@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        doGet(req, resp);
    }


}
