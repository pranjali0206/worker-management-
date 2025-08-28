package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.Deal;
import models.User;
import models.Work;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/customer_dashboard.do")
public class CustomerDashboardServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        String nextPage = "login.do?role_id=2";
        User user = (User)session.getAttribute("user");
        if(user!=null) {
            ArrayList<Work> works = Work.collectWorks(); 
            ArrayList<Deal> deals = Deal.getAllDealsAsCustomer(user.getUserId());
            request.setAttribute("deals", deals);
            request.setAttribute("works", works);
            nextPage = "customer_dashboard.jsp";
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }  

    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        doGet(request, response);
    }   
}
