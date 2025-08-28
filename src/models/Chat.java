package models;

import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.Database;

public class Chat {
    // variable 
    private Integer chatId;
    private Deal deal;
    private Boolean fromTo;
    private Date postDate;
    private String message;

    // constructor
    public Chat() {

    }

    public Chat(Deal deal, Boolean fromTo, String message) {
        this.deal = deal;
        this.fromTo = fromTo;
        this.message = message;
    }

    public Chat(Integer chatId, Boolean fromTo, Date postDate, String message) {
        this.chatId = chatId;
        this.fromTo = fromTo;
        this.postDate = postDate;
        this.message = message;
    }

    public Boolean saveChat() {
        boolean flag = false;
        try{
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "insert into chats (deal_id,from_to,message) value (?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, deal.getDealId());
            ps.setBoolean(2, fromTo);
            ps.setString(3, message);
            int val = ps.executeUpdate();
            if(val == 1) 
                flag = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public static ArrayList<Chat> getCollectChat(Deal deal) {
        ArrayList<Chat> chats = new ArrayList<>();
        try{
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select chat_id,from_to,post_date,message from chats where deal_id=? order by post_date asc";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, deal.getDealId());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                chats.add(new Chat(rs.getInt(1), rs.getInt(2) == 1, rs.getDate(3), rs.getString(4)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return chats; 
    }

    // getter and setter
    public Integer getChatId() {
        return chatId;
    }

    public void setChatId(Integer chatId) {
        this.chatId = chatId;
    }

    public Deal getDeal() {
        return deal;
    }

    public void setDeal(Deal deal) {
        this.deal = deal;
    }

    public Boolean getFromTo() {
        return fromTo;
    }

    public void setFromTo(Boolean fromTo) {
        this.fromTo = fromTo;
    }

    public Date getPostDate() {
        return postDate;
    }

    public void setPostDate(Date postDate) {
        this.postDate = postDate;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
