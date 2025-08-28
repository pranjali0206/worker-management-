package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

import models.User;

@WebServlet("/email_verify.do")
public class EmailVerifyServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String email = request.getParameter("email");
        String verificationCode = request.getParameter("verification_code");
        Integer roleId = Integer.parseInt(request.getParameter("role_id"));

        boolean flag = User.verifyEmail(email, verificationCode, roleId);

        String nextPage = "dashboard.jsp" ;            

        if(flag) 
            nextPage = "login.jsp?role_id="+roleId;

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
