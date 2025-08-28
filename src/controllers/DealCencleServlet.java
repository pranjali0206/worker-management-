package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import utils.MessageTemplate;
import models.Deal;

@WebServlet("/deal_cencle.do")
public class DealCencleServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User)session.getAttribute("user");
        String nextPage = "login.do?role_id=1";
        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));

            if(Deal.cencleDeal(dealId)) {
                String msg = MessageTemplate.getCencleDealMessage();
                nextPage = "message.jsp?color=alert-danger&message="+msg;
            }
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
