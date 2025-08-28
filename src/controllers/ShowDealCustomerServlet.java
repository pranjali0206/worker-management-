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
import models.Review;

@WebServlet("/show_deal_customer.do")
public class ShowDealCustomerServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String nextPage = "login.do?role_id=2";
        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
            Deal deal = new Deal(dealId);
            deal.getDetailCustomer();

            Review review = new Review(new Deal(dealId));
            review.collectReviewByDeal();

            if(deal.getWorkStatus().getWorkStatusId() == 5 && deal.getPaymentStatus().getPaymentStatusId() == 5) {
                deal.doneDeal();
            }
            request.setAttribute("deal", deal);
            request.setAttribute("review", review);
            nextPage = "show_deal_on_customer.jsp";
        }
        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
