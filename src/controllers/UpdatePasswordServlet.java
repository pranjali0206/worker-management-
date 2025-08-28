package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import utils.MessageTemplate;
import models.User;

@WebServlet("/update_password.do")
public class UpdatePasswordServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.getRequestDispatcher("update_password.jsp").forward(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer roleId = Integer.parseInt(request.getParameter("role_id"));
        String email = request.getParameter("email");
        String verificationCode = request.getParameter("verification_code");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");

        String nextPage ="update_password.jsp?email=" + email + "&verification_code="+ verificationCode + "&role_id=" + roleId;
        if(password.equals(confirmPassword)) {
            if(User.updatePassword(email, verificationCode, password)) {
                nextPage = "login.jsp?role_id=" + roleId;
            }
        } else {
            request.setAttribute("password_err_message", MessageTemplate.getMissMatchPassword());
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
