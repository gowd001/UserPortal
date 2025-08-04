package com.example.userportal.servlet;

import com.example.userportal.model.User;
import com.example.userportal.dao.UserDAO;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String userid = request.getParameter("userid");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User(username, userid, email, password);
        UserDAO dao = new UserDAO();

        if (dao.registerUser(user)) {
            response.sendRedirect("login.jsp");
        } else {
            response.getWriter().println("Registration failed.");
        }
    }
}
