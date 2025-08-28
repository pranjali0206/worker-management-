package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.Database;

public class Gender {
    // variable
    private Integer genderId;
    private String name;

    // constructor
    public Gender() {

    }

    public Gender(Integer genderId) {
        this.genderId = genderId;
    }

    public Gender(Integer genderId, String name) {
        this.genderId = genderId;
        this.name = name;
    }

    public void getGenderName() {
        try{
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);
            String query = "select name from genders where gender_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, genderId);
            ResultSet rs = ps.executeQuery();
           if(rs.next()) {
                name = rs.getString(1);
           }
        } catch(ClassNotFoundException|SQLException e) {
            e.printStackTrace();
        }
    }

    public static ArrayList<Gender> collectAllGenders() {
        ArrayList<Gender> genders = new ArrayList<>();

        try{
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);
            String query = "select gender_id,name from genders";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                genders.add(new Gender(rs.getInt(1), rs.getString(2)));
            }
        } catch(ClassNotFoundException|SQLException e) {
            e.printStackTrace();
        }
        return genders;
    }

    // getter and setter
    public Integer getGenderId() {
        return genderId;
    } 

    public void setGenderId(Integer genderId) {
        this.genderId = genderId;
    }

    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
}
