package controllers;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

import models.Chat;
import models.Deal;

@WebServlet("/save_chat.do")
public class SaveChatServlet extends HttpServlet {
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Integer dealId = Integer.parseInt(request.getParameter("deal_id"));
        Integer roleId = Integer.parseInt(request.getParameter("role_id"));
        String message = request.getParameter("message");

        Chat chat = new Chat(new Deal(dealId), roleId == 1, message);
        if (chat.saveChat()) {
            ArrayList<Chat> chats = Chat.getCollectChat(new Deal(dealId));
            request.setAttribute("chats", chat);

            Gson gson = new Gson();
            String resp = gson.toJson(chats);
            response.getWriter().write(resp);
        }
    }
}
