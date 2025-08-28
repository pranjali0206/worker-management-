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

@WebServlet("/update_work_status.do")
public class UpdateWorkStatus extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        User user = (User)session.getAttribute("user");

        String nextPage = "index.jsp";

        if(user != null) {
            Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
            Integer workStatusId = Integer.parseInt(request.getParameter("work_status_id"));
            Deal.updateWorkStatus(dealId,workStatusId);
            
            if(user.getRole().getRoleId() == 1)
                nextPage = "show_deal.do?deal_id="+ String.valueOf(dealId);
            else 
                nextPage = "show_deal_customer.do?deal_id="+ String.valueOf(dealId);

        }

        response.sendRedirect(nextPage);
    }
}
