package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.ResultSet;

import java.util.ArrayList;

import utils.Database;

public class Work {
    // variable
    private Integer workId;
    private User user;
    private Skill skill;
    private String title;
    private String description;
    private Integer rate;
    private Boolean discount;
    private Date registrationDate;
    private String imagePath;
    private String logo;

    // constructor
    public Work() {
    } 

    public Work(String title, User user) {
        this.title = title;
        this.user = user;
    }

    public Work(String title) {
        this.title = title;
    }

    public Work(Skill skill, String logo, String imagePath) {
        this.skill = skill;
        this.logo = logo;
        this.imagePath = imagePath;
    }

    public Work(Skill skill, String logo, String imagePath,User user) {
        this(skill, logo, imagePath);
        this.user = user;
    }

    public Work(String title, Skill skill,User user, String imagePath, String logo) {
        this(skill, logo, imagePath, user);
        this.title = title;
    }

    public Work(Integer workId,String title, Skill skill,User user, String logo) {
        this.workId = workId;
        this.title = title;
        this.skill = skill;
        this.user = user;
        this.logo = logo;
    }

    public Work(Integer workId) {
        this.workId = workId;
    }

    public Work(Integer workId, User user) {
        this.workId = workId;
        this.user = user;
    }

    public Work(Integer workId, Skill skill, String title, String description, Integer rate, Boolean discount, String logo) {
        this.workId = workId;
        this.skill = skill;
        this.title = title;
        this.description = description;
        this.rate = rate;
        this.discount = discount;
        this.logo = logo;
    }

    public Work(User user, Skill skill, String title, String description, Integer rate, Boolean discount) {
        this.user = user;
        this.skill = skill;
        this.title = title;
        this.description = description;
        this.rate = rate;
        this.discount = discount;
    }

    public Work(Integer workId, User user, Skill skill, String title, String description, Integer rate,
            Boolean discount) {
        this.workId = workId;
        this.user = user;
        this.skill = skill;
        this.title = title;
        this.description = description;
        this.rate = rate;
        this.discount = discount;
    }

    public Work(Integer workId, User user, Skill skill, String title, String description, Integer rate,
            Boolean discount, String imagePath, String logo) {
        this.workId = workId;
        this.user = user;
        this.skill = skill;
        this.title = title;
        this.description = description;
        this.rate = rate;
        this.discount = discount;
        this.imagePath = imagePath;
        this.logo = logo;
    }

    public static ArrayList<Work> collectAllWorkCitySkill(Integer cityId, Integer skillId) {
        ArrayList<Work> works = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (Exception e) {
            e.printStackTrace();
        }
        try(Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select work_id,w.user_id,skill_id,title,description,rate,discount,image_path,logo from works as w inner join users as u inner join cities as c where w.user_id = u.user_id and u.city_id = c.city_id and c.city_id = ? and skill_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, cityId);
            ps.setInt(2, skillId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                works.add(new Work(rs.getInt(1), new User(rs.getInt(2)), new Skill(rs.getInt(3)), rs.getString(4), rs.getString(5), rs.getInt(6), rs.getInt(7) == 1,rs.getString(8),rs.getString(9)));
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
        return works;
    }

    public static ArrayList<Work> collectWorksSkill(Integer skillId) {
        ArrayList<Work> works = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select work_id,w.user_id,w.skill_id,title,description,rate,discount,image_path,logo from works as w inner join skills as s where w.skill_id = s.skill_id and s.skill_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, skillId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                works.add(new Work(rs.getInt(1), new User(rs.getInt(2)), new Skill(rs.getInt(3)), rs.getString(4), rs.getString(5), rs.getInt(6), rs.getInt(7) == 1,rs.getString(8),rs.getString(9)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return works;
    }

    public static ArrayList<Work> collectWorksCity(Integer cityId) {
        ArrayList<Work> works = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select work_id,w.user_id,skill_id,title,description,rate,discount,image_path,logo from works as w inner join users as u inner join cities as c where w.user_id = u.user_id and u.city_id = c.city_id and c.city_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, cityId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                works.add(new Work(rs.getInt(1), new User(rs.getInt(2)), new Skill(rs.getInt(3)), rs.getString(4), rs.getString(5), rs.getInt(6), rs.getInt(7) == 1,rs.getString(8),rs.getString(9)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return works;
    }

    public static boolean uploadLogo(String logo, Integer workId) {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update works set logo=? where work_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, logo);
            ps.setInt(2, workId);
            int val = ps.executeUpdate();
            if(val == 1)
                flag = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public void addImagePath() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update works set image_path=? where work_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, imagePath);
            ps.setInt(2, workId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static ArrayList<Work> collectWorks() {
        ArrayList<Work> works = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select work_id,user_id,skill_id,title,description,rate,discount,image_path,logo from works";
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                works.add(new Work(rs.getInt(1), new User(rs.getInt(2)), new Skill(rs.getInt(3)), rs.getString(4), rs.getString(5), rs.getInt(6), rs.getInt(7) == 1,rs.getString(8),rs.getString(9)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return works;
    }

    public void collectDetail() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select w.skill_id,w.title,w.description,w.rate,w.discount,w.image_path,u.name,u.dob,u.gender_id,g.name,u.address,w.logo from works as w inner join users as u inner join genders as g where u.user_id = w.user_id and g.gender_id = u.gender_id and work_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, workId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                skill = new Skill(rs.getInt(1));
                title = rs.getString(2);
                description = rs.getString(3);
                rate = rs.getInt(4);
                discount = (rs.getInt(5) == 1);
                imagePath = rs.getString(6);
                user = new User(rs.getString(7),rs.getDate(8),new Gender(rs.getInt(9), rs.getString(10)),rs.getString(11));
                logo = rs.getString(12);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

    }

    public static ArrayList<Work> collectAllWork(User user) {
        ArrayList<Work> works = new ArrayList<>();

        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select work_id,skill_id,title,description,rate,discount,logo from works where user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1,user.getUserId());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                works.add(new Work(rs.getInt(1), new Skill(rs.getInt(2)), rs.getString(3), rs.getString(4), rs.getInt(5), (rs.getInt(6))==1, rs.getString(7)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return works;
    }


    public int saveWork() {
        int result = 0; // exception 

        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String qurey = "insert into works (user_id,skill_id,title,description,rate,discount) value (?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(qurey,PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, user.getUserId());
            ps.setInt(2,skill.getSkillId());
            ps.setString(3, title);
            ps.setString(4, description);
            ps.setInt(5,rate);
            ps.setBoolean(6, discount);

            int val = ps.executeUpdate();

            if(val == 1) {
                ResultSet rs = ps.getGeneratedKeys();
                if(rs.next())
                    result = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return result;
    }



    // getter and setter
    public Integer getWorkId() {
        return workId;
    }

    public void setWorkId(Integer workId) {
        this.workId = workId;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Skill getSkill() {
        return skill;
    }

    public void setSkill(Skill skill) {
        this.skill = skill;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Integer getRate() {
        return rate;
    }
    
    public void setRate(Integer rate) {
        this.rate = rate;
    }

    public Boolean getDiscount() {
        return discount;
    }

    public void setDiscount(Boolean discount) {
        this.discount = discount;
    }

    public Date getRegistrationDate() {
        return registrationDate;
    }

    public void setRegistrationDate(Date registrationDate) {
        this.registrationDate = registrationDate;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getLogo() {
        return logo;
    }

    public void setLogo(String logo) {
        this.logo = logo;
    }
}
