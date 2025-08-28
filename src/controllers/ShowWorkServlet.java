package controllers;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

import models.Review;
import models.Role;
import models.User;
import models.Work;


@WebServlet("/show_work.do")
public class ShowWorkServlet extends HttpServlet {
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        ServletContext context = getServletContext();
        String nextPage = "login.do?role_id=1";
        User user = (User)session.getAttribute("user");
        if(user != null) {
            Integer workId = Integer.parseInt(request.getParameter("work_id"));
            String path = context.getRealPath("/WEB-INF/uploads/"+ (Role.types[user.getRole().getRoleId()-1]).toLowerCase() + "/" + user.getEmail() +"/" + workId);
            File file = new File(path);
            String[] imageArrays = file.list();
            String [] imageArray = new String[imageArrays.length -1];
            int i=0;
            for(String img : imageArrays) {
                if(!img.equals("logo"))
                    imageArray[i++] = img;
            }
            
            Work work = new Work(workId,user);
            work.collectDetail();
            ArrayList<Review> reviews = Review.collectAllReviews(work.getWorkId());
            request.setAttribute("reviews", reviews);
            request.setAttribute("work", work);
            request.setAttribute("imageArray", imageArray);
            nextPage = "show_work.jsp";
        }

        request.getRequestDispatcher(nextPage).forward(request, response);
    }
}
