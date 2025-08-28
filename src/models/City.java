package models;

import java.util.ArrayList;

import utils.Database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class City {
    // variable
    private Integer cityId;
    private String name;
    private State state;

    // constructor
    public City() {
    }

    public City(Integer cityId) {
        this.cityId = cityId;
    }

    public City(Integer cityId, String name, State state) {
        this.cityId = cityId;
        this.name = name;
        this.state = state;
    }

    public void getCityName() {
        try{
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);
            String query = "select c.name,c.state_id,s.name from cities as c inner join states as s where s.state_id = c.state_id and c.city_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, cityId);
            ResultSet rs = ps.executeQuery();
           if(rs.next()) {
                name = rs.getString(1);
                state = new State(rs.getInt(2), rs.getString(3));
           }
        } catch(ClassNotFoundException|SQLException e) {
            e.printStackTrace();
        }
    }

    public static ArrayList<City> collectAllCities() {
        ArrayList<City> cities = new ArrayList<>();

        try{
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);
            String query = "select city_id,c.name,s.name from cities as c inner join states as s where c.state_id=s.state_id order by c.name";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                cities.add(new City(rs.getInt(1), rs.getString(2), new State(rs.getString(3))));
            }
        } catch(ClassNotFoundException|SQLException e) {
            e.printStackTrace();
        }
        return cities;
    }

    // getter and setter
    public Integer getCityId() {
        return cityId;
    }

    public void setCityId(Integer cityId) {
        this.cityId = cityId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public State getState() {
        return state;
    }

    public void setState(State state) {
        this.state = state;
    }
}
