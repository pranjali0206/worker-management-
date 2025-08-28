package controllers;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

import models.Review;
import models.User;
import models.Work;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/show_work_on_customer.do")
public class ShowWorkOnCustomer extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        ServletContext context = getServletContext();
        User user = (User)session.getAttribute("user");
        String nextPage = "login.do?role_id=2";
        if(user != null) {
            Integer workId = Integer.parseInt(request.getParameter("work_id"));
            Work work = new Work(workId);
            work.collectDetail();

            ArrayList<Review> reviews = Review.collectAllReviews(work.getWorkId());


            File file = new File(context.getRealPath(work.getImagePath()));
            String[] imageArrays = file.list();
            String [] imageArray = new String[imageArrays.length -1];
            int i=0;
            for(String img : imageArrays) {
                if(!img.equals("logo"))
                    imageArray[i++] = img;
            }

            request.setAttribute("reviews", reviews);
            request.setAttribute("work", work);
            request.setAttribute("strarr", imageArray);
            nextPage="show_work_on_customer.jsp";
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
