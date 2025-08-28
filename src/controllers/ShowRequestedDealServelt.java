package controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Deal;

@WebServlet("/show_request_deal.do")
public class ShowRequestedDealServelt extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String nextPage = "login.do?role_id=1";
        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
            Deal deal = new Deal(dealId);
            deal.getRequesedDealDetail();
            request.setAttribute("deal", deal);
            nextPage = "show_requested_deal.jsp";
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
