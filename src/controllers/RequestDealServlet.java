package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Work;
import utils.MessageTemplate;
import models.Deal;

@WebServlet("/request_deal.do")
public class RequestDealServlet extends HttpServlet {
    // public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
    //     Integer workId = Integer.parseInt(request.getParameter("work_id"));
    //     String nextPage = "login.do?role_id=2";
    //     HttpSession session = request.getSession();
    //     User user = (User)session.getAttribute("user");
    //     if(user != null) {
    //         // Deal deal = new Deal(new Work(workId),user);
    //         // if(deal.requestDeal()) {
    //         //     String msg = MessageTemplate.getRequestDealMessage();
    //         //     nextPage = "message.jsp?color=alert-success&message="+msg;
    //         // } else {
    //         //     String msg = MessageTemplate.getRequestDealFailMessage();
    //         //     nextPage = "message.jsp?color=alert-warning&message="+msg;
    //         // }
    //     }
    //     request.getRequestDispatcher(nextPage).forward(request, response);
    // }

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String nextPage = "login.do?role_id=2";
        if(user != null) {
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            Integer workId = Integer.parseInt(request.getParameter("work_id"));
            Deal deal = new Deal(new Work(workId), user, title, description);
            if(deal.requestDeal()) {
                String msg = MessageTemplate.getRequestDealMessage();
                nextPage = "message.jsp?color=alert-success&message="+msg;
            } else {
                String msg = MessageTemplate.getRequestDealFailMessage();
                nextPage = "message.jsp?color=alert-warning&message="+msg;
            }
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
