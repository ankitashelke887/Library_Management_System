package com.library.servlet;

import java.io.IOException;

import com.library.dao.Admindao;
import com.library.dao.Userdao;
import com.library.dao.imp.AdmindaoImp;
import com.library.dao.imp.UserdaoImp;
import com.library.dto.Admin;
import com.library.dto.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class Login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)throws ServletException, IOException {


        String role = req.getParameter("role");
        String email = req.getParameter("email");
        String password = req.getParameter("password");


        if(role.equals("admin")) {
            Admindao adao = new AdmindaoImp();
            Admin a = adao.getbymailandpassword(email, password);

            if(a != null) {

                HttpSession session = req.getSession();
                session.setAttribute("admin", a);
                req.setAttribute("success", "Admin login Successful!");
                req.getRequestDispatcher("admindashboard.jsp").forward(req, resp);

            }
            else {
                req.setAttribute("error", "Invalid Admin email or password!");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }

        }
        else if(role.equals("user")) {
            Userdao udao = new UserdaoImp();
            Users us = udao.getbymailandpassword(email, password);

            if(us != null) {
                HttpSession session = req.getSession();
                session.setAttribute("user", us);
                req.setAttribute("success", "User login Successful!");
                req.getRequestDispatcher("userdashboard.jsp").forward(req, resp);
            }
            else {
                req.setAttribute("error", "Invalid User email or password!");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
            }

        }

    }

}