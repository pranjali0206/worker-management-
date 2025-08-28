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

@WebServlet("/save_review.do")
public class SaveReviewServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        String nextPage = "login.do?role_id=2";
        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
            String message = request.getParameter("message");
            Float rating = Float.parseFloat(request.getParameter("rating"));

            Review review = new Review(new Deal(dealId),message,rating);
            review.save();
            nextPage = "show_deal_customer.do?deal_id="+dealId;
        }
        response.sendRedirect(nextPage);
    }
}
