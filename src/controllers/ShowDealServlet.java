package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;
import models.Deal;
import models.Review;

import java.io.IOException;

@WebServlet("/show_deal.do")
public class ShowDealServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User)session.getAttribute("user");
        String nextPage = "login.do?role_id=1";
        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
            Deal deal = new Deal(dealId);
            deal.getDetail();
            
            Review review = new Review(deal);
            review.collectReviewByDeal();

            if(deal.getWorkStatus().getWorkStatusId() == 5 && deal.getPaymentStatus().getPaymentStatusId() == 5) {
                deal.doneDeal();
            }
            request.setAttribute("review", review);
            request.setAttribute("deal", deal);
            nextPage = "show_deal.jsp";
        } 
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
