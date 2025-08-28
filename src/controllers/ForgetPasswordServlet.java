package controllers;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import java.io.IOException;

import models.User;
import utils.AppUtil;
import utils.EmailSender;
import utils.EmailTemplates;
import utils.MessageTemplate;

@WebServlet("/forget_password.do")
public class ForgetPasswordServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        request.getRequestDispatcher("forget_password.jsp").forward(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String email = request.getParameter("email");
        String verificationCode = AppUtil.generateEmailVerificationCode();
        Integer roleId = Integer.parseInt(request.getParameter("role_id"));

        String nextPage = "forget_password.jsp?role_id=" + roleId + "&email=" + email;

        if (User.checkEmail(email, verificationCode, roleId)) {
            String message = MessageTemplate.getForgetPasswordMessage(email);
            nextPage = "message.jsp?color=alert-success&message=" + message;

            String subject = "Forget Password Mail";
            String emailContent = EmailTemplates.generateForgetPasswordMail(email, verificationCode, roleId);
            EmailSender.sendEmail(email, subject, emailContent);
        } else {
            request.setAttribute("email_err_message", MessageTemplate.getIncorrectEmailMessage());
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}