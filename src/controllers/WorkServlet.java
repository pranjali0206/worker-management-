package controllers;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.annotation.WebServlet;

import models.Role;
import models.Skill;
import models.User;
import models.Work;

@WebServlet("/work.do")
public class WorkServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        ServletContext context = getServletContext();
        
        User user = (User)session.getAttribute("user");
        String nextPage = "login.do?role_id=1";

        if(user != null) {
            Integer skillId = Integer.parseInt(request.getParameter("skill_id"));
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            Integer rate = 0;
            if(!request.getParameter("rate").equals("")) 
                rate = Integer.parseInt(request.getParameter("rate"));
            Integer discount = Integer.parseInt(request.getParameter("discount"));

            Work work = new Work(user,new Skill(skillId),title,description,rate,(discount==1));
            
            Integer loc = work.saveWork();
            if(loc != 0)  {
                work.setWorkId(loc);
                String path = "/WEB-INF/uploads/" + Role.types[user.getRole().getRoleId() - 1].toLowerCase() + "/" + user.getEmail();
                String userPath = context.getRealPath(path);
                File file = new File(userPath,loc.toString() + "/logo");
                work.setImagePath(path+"/"+loc.toString());
                work.addImagePath();
                file.mkdirs();
                nextPage = "worker_dashboard.do";
            }
        }
        response.sendRedirect(nextPage);
    }
}
