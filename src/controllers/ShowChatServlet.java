package controllers;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import models.Chat;
import models.Deal;

import com.google.gson.Gson;

import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/show_chat.do")
public class ShowChatServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
        ArrayList<Chat> chats = Chat.getCollectChat(new Deal(dealId));
        request.setAttribute("chats", chats);

        Gson gson = new Gson();
        String resp = gson.toJson(chats);
        response.getWriter().write(resp);
    }
}
