package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import utils.MessageTemplate;

import models.User;
import models.Role;
import models.Status;

import java.io.IOException;

@WebServlet("/login.do")
public class LoginServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession(); 
        
        Integer roleId = Integer.parseInt(request.getParameter("role_id"));
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        String nextPage = "login.jsp";

        User user = new User(email,password,new Role(roleId));
        int result = user.login();

        if(result == 0) {

        } else if(result == 1) {
            request.setAttribute("email_err_message", MessageTemplate.getIncorrectEmailMessage());
        } else if(result == 2) {
            request.setAttribute("password_err_message", MessageTemplate.getInvalidPasswordMessage());
        } else if(result == 3) {
            int statusId = user.getStatus().getStatusId();
            if(statusId == Status.ACTIVE) {
                session.setAttribute("user", user);
                if(user.getRole().getRoleId() == 1) {
                    nextPage = "worker_dashboard.do";
                } else {
                    nextPage = "customer_dashboard.do";
                }
            } else if(statusId == Status.EMAIL_VERIFIED) {
                String msg = MessageTemplate.getIncompleteManualVerificationMessage();
                nextPage = "message.jsp?color=alert-secondary&message="+msg;
            } else if(statusId == Status.INACTIVE) {
                String msg = MessageTemplate.getIncompleteEmailVerificationMessage(email);
                nextPage = "message.jsp?color=alert-secondary&message="+msg;
            } else if(statusId == Status.CLOSED) {
                
            } else if(statusId == Status.BLOCKED) {
                
            }
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
