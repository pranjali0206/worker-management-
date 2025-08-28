package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;


import org.jasypt.util.password.StrongPasswordEncryptor;

import utils.Database;

public class User {
    // variable
    private Integer userId;
    private String name;
    private String email;
    private String password;
    private String contact;
    private City city;
    private Integer pinCode;
    private String address;
    private String verificationCode;
    private Long verificationTime;
    private Status status;
    private String profileImg;
    private Gender gender;
    private Date dob;
    private Role role;

    private static StrongPasswordEncryptor spe = new StrongPasswordEncryptor();

    // constructor
    public User() {
    }

    public User(Integer userId) {
        this.userId = userId;
    }

    public User(String name) {
        this.name = name;
    }

    public User(String name, Date dob) {
        this.name = name;
        this.dob = dob;
    }

    public User(String name, Date dob, Gender gender, String address) {
        this.name = name;
        this.dob = dob;
        this.gender = gender;
        this.address = address;
    }

    public User(Integer userId, String name) {
        this(userId);
        this.name = name;
    }

    public User(String email, String verificationCode) {
        this.email = email;
        this.verificationCode = verificationCode;
    }

    public User(String email, String password, Role role) {
        this.email = email;
        this.password = password;
        this.role = role;
    }

    public User(String name, Gender gender, Date dob, String address) {
        this.name = name;
        this.gender = gender;
        this.dob = dob;
        this.address = address;
    }  

    public User(String name, String email, String password, String contact, City city, String address,
            String verificationCode, Gender gender, Role role, Date dob) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.contact = contact;
        this.city = city;
        this.address = address;
        this.verificationCode = verificationCode;
        this.gender = gender;
        this.role = role;
        this.dob = dob;
    }

    public static boolean updatePassword(String email, String verificationCode, String password) {
        boolean flag = false;

        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update users set password=?, verification_code=null where email=? and verification_code=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, spe.encryptPassword(password));
            ps.setString(2, email);
            ps.setString(3, verificationCode);
            int val = ps.executeUpdate();
            if(val == 1) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public static boolean checkEmail(String email, String verificationCode, Integer roleId) {
        boolean flag = false;

        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update users set verification_code=? where email=? and role_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, verificationCode);
            ps.setString(2, email);
            ps.setInt(3, roleId);
            int val = ps.executeUpdate();
            if(val == 1) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

    public boolean uploadImg() {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update users set profile_img=? where user_id =?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, profileImg);
            ps.setInt(2, userId);
            int val = ps.executeUpdate();
            if(val == 1) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public void getEmailVerificationDetails() {
        try {
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);

            String query = "update users set verification_code=? where email=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, verificationCode);
            ps.setString(2, email);

            ps.executeUpdate();

            query = "select name, role_id from users where email=?";
            ps = con.prepareStatement(query);

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                name = rs.getString(1);
                role = new Role(rs.getInt(2));
            }

            con.close();
        } catch(SQLException|ClassNotFoundException e) {
            e.printStackTrace();
        }
    } 

    public int login() {
        int result = 0; // execption generate;

        try {
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);

            String query = "select u.password,u.user_id,u.name,u.contact,u.city_id,u.pin_code,u.address,u.status_id,u.profile_img,u.gender_id,u.dob,u.role_id,c.name,c.state_id,s.name,g.name from users as u inner join cities as c inner join states as s inner join genders as g where u.city_id = c.city_id and c.state_id = s.state_id and u.gender_id = g.gender_id and email=? and role_id = ?";
            
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setInt(2, role.getRoleId());

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                if(spe.checkPassword(password, rs.getString(1))) {
                    result = 3; // succsess
                    System.out.println(result);

                    userId = rs.getInt(2);
                    name = rs.getString(3);
                    contact = rs.getString(4);
                    city = new City(rs.getInt(5),rs.getString(13),new State(rs.getInt(14), rs.getString(15)));
                    pinCode = rs.getInt(6);
                    address = rs.getString(7);
                    status = new Status(rs.getInt(8));
                    profileImg = rs.getString(9);
                    gender = new Gender(rs.getInt(10),rs.getString(16));
                    dob = rs.getDate(11);
                    role = new Role(rs.getInt(12));
                } else {
                    result = 2; // invalid password
                    System.out.println(result);
                }
            } else {
                result = 1; // invalid email
            }
        } catch (SQLException|ClassNotFoundException e) {
            e.printStackTrace();
        }
        return result;
    }

    public static boolean verifyEmail(String email, String verificationCode, Integer roleId) {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
            Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);

            String query = "update users set verification_code=null,status_id=? where email=? and verification_code=?";
            PreparedStatement ps = con.prepareStatement(query);

            if(roleId == 1) {
                ps.setInt(1, Status.EMAIL_VERIFIED);
            } else {
                ps.setInt(1, Status.ACTIVE);
            }
            ps.setString(2, email);
            ps.setString(3, verificationCode);

            int val = ps.executeUpdate();

            if(val == 1)
                flag = true;


            con.close();
        } catch(SQLException|ClassNotFoundException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public boolean saveUser() {
        boolean flag = false;

        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        Connection con = null;
        try {
            con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword);

            String query = "insert into users (name, email, password, contact, city_id, address, verification_code, gender_id, role_id, dob) value (?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, spe.encryptPassword(password));
            ps.setString(4, contact);
            ps.setInt(5, city.getCityId());
            ps.setString(6, address);
            ps.setString(7, verificationCode);
            ps.setInt(8, gender.getGenderId());
            ps.setInt(9, role.getRoleId());
            ps.setDate(10, dob);

            int val = ps.executeUpdate();

            if (val == 1) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return flag;
    }

    // getter and setter
    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public City getCity() {
        return city;
    }

    public void setCity(City city) {
        this.city = city;
    }

    public Integer getPinCode() {
        return pinCode;
    }

    public void setPinCode(Integer pinCode) {
        this.pinCode = pinCode;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getVerificationCode() {
        return verificationCode;
    }

    public void setVerificationCode(String verificationCode) {
        this.verificationCode = verificationCode;
    }

    public Long getVerificationTime() {
        return verificationTime;
    }

    public void setVerificationTime(Long verificationTime) {
        this.verificationTime = verificationTime;
    }

    public Status getStatus() {
        return status;
    }

    public void setStatus(Status status) {
        this.status = status;
    }

    public String getProfileImg() {
        return profileImg;
    }

    public void setProfileImg(String profileImg) {
        this.profileImg = profileImg;
    }

    public Gender getGender() {
        return gender;
    }

    public void setGender(Gender gender) {
        this.gender = gender;
    }

    public Date getDob() {
        return dob;
    }

    public void setDob(Date dob) {
        this.dob = dob;
    }

    public Role getRole() {
        return role;
    }

    public void setRole(Role role) {
        this.role = role;
    }
}
