package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;

import utils.Database;

public class Review {
    // variable
    private Integer reviewId;
    private Deal deal;
    private Date reviewDate;
    private String message;
    private Float rating;

    // constructor
    public Review() {

    }

    public Review(Deal deal, String message, Float rating) {
        this.deal = deal;
        this.message = message;
        this.rating = rating;
    }

    public Review(Deal deal) {
        this.deal = deal;
    }

    public Review(Date reviewDate, String message, Float rating,Deal deal) {
        this.reviewDate = reviewDate;
        this.message = message;
        this.rating = rating;
        this.deal = deal;
    }

    public static ArrayList<Review> collectAllReviews(Integer workId) {
        ArrayList<Review> reviews = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select r.message,r.review_date,r.rating,u.name from reviews as r inner join deals as d inner join works as w inner join users as u where r.deal_id = d.deal_id and w.work_id = d.work_id and u.user_id = d.user_id and w.work_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, workId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                reviews.add(new Review(rs.getDate(2), rs.getString(1), rs.getFloat(3),new Deal(new User(rs.getString(4)))));
            }
        } catch (SQLException e) {
            e.printStackTrace();  
        }
        return reviews;
    }


    public void collectReviewByDeal() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select review_id,review_date,message,rating from reviews where deal_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, deal.getDealId());
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                reviewId = rs.getInt(1);
                reviewDate = rs.getDate(2);
                message = rs.getString(3);
                rating = rs.getFloat(4);
            }
        } catch (SQLException e) {
            e.printStackTrace();  
        }
    }

    public void save() {
        try{
            Class.forName(Database.driver);
        } catch(ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "insert into reviews (deal_id,message,rating) value (?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, deal.getDealId());
            ps.setString(2, message);
            ps.setFloat(3, rating);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // getter and setter
    public Integer getReviewId() {
        return reviewId;
    }

    public void setReviewId(Integer reviewId) {
        this.reviewId = reviewId;
    }

    public Deal getDeal() {
        return deal;
    }

    public void setDeal(Deal deal) {
        this.deal = deal;
    }

    public Date getReviewDate() {
        return reviewDate;
    }

    public void setReviewDate(Date reviewDate) {
        this.reviewDate = reviewDate;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public Float getRating() {
        return rating;
    }

    public void setRating(Float rating) {
        this.rating = rating;
    }
}
