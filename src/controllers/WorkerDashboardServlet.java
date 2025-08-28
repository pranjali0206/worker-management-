package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Work;
import models.Deal;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/worker_dashboard.do")
public class WorkerDashboardServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String nextPage = "login.do?role_id=1";
        HttpSession session = request.getSession();

        User user =(User)session.getAttribute("user");

        if(user != null) {
            ArrayList<Work> works = Work.collectAllWork(user);
            ArrayList<Deal> requestedDeals = Deal.collectRequestDeal(user.getUserId());
            ArrayList<Deal> deals = Deal.getAllDeals(user.getUserId());
            request.setAttribute("deals", deals);
            request.setAttribute("requestedDeals", requestedDeals);
            request.setAttribute("works", works);
            nextPage = "worker_dashboard.jsp";
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }  

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        doGet(request, response);
    }   
}
