package models;

import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;

import utils.Database;

public class Skill {
    // variable
    private Integer skillId;
    private String name;

    // constructor
    public Skill() {
    }

    public Skill(Integer skillId) {
        this.skillId = skillId;
    }

    public Skill(Integer skillId, String name) {
        this.skillId = skillId;
        this.name = name;
    }

    public static ArrayList<Skill> collectAllSkills() {
        ArrayList<Skill> skills = new ArrayList<>();

        try {
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);
            String query = "select * from skills";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                skills.add(new Skill(rs.getInt(1),rs.getString(2)));
            }
        } catch(SQLException|ClassNotFoundException e) {
            e.printStackTrace();
        }

        return skills;
    }

    // getter and setter
    public Integer getSkillId() {
        return skillId;
    }

    public void setSkillId(Integer skillId) {
        this.skillId = skillId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
