package controllers;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;

import models.Work;

import com.google.gson.Gson;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/work_sort_skill.do")
public class WorkSortSkillServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer skill_id = Integer.parseInt(request.getParameter("skill_id"));
        ArrayList<Work> work = Work.collectWorksSkill(skill_id);
        Gson gson = new Gson();
        String works = gson.toJson(work);
        response.getWriter().write(works);
    }
}
