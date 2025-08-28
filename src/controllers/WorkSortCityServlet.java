package controllers;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

import models.Work;

@WebServlet("/work_sort_city.do")
public class WorkSortCityServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer cityId = Integer.parseInt(request.getParameter("city_id"));
        ArrayList<Work> work = Work.collectWorksCity(cityId);
        Gson gson = new Gson();
        String works = gson.toJson(work);
        response.getWriter().write(works);
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer cityId = Integer.parseInt(request.getParameter("city_id"));
        Integer skillId = Integer.parseInt(request.getParameter("skill_id"));
        ArrayList<Work> work = Work.collectAllWorkCitySkill(cityId,skillId);
        Gson gson = new Gson();
        String works = gson.toJson(work);
        response.getWriter().write(works);
    }
}
