package models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;

import utils.Database;

public class Deal {
    // variable
    private Integer dealId;
    private Work work;
    private User user;
    private Date startDate;
    private Date endDate;
    private Integer dealAmount;
    private PaymentStatus paymentStatus;
    private WorkStatus workStatus;
    private DealStatus dealStatus;
    private String title;
    private String description;

    // constructor
    public Deal() {
    }

    public Deal(Integer dealId) {
        this.dealId = dealId;
    }

    public Deal(User user) {
        this.user = user;
    }

    public Deal(Work work, User user, String title, String description) {
        this.work = work;
        this.user = user;
        this.title = title;
        this.description = description;
    }

    public Deal(Integer dealId,String title, Work work) {
        this.dealId = dealId;
        this.title = title;
        this.work = work;
    }

    public Deal(Integer dealId,String title, User user, Work work) {
        this(dealId, title, work);
        this.user = user;
    }

    public Deal(Integer dealId, User user, Work work) {
        this.dealId = dealId;
        this.user = user;
        this.work = work;
    }

    public void getRequesedDealDetail() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select d.title,d.description,u.name,u.gender_id,g.name,u.dob,u.address,w.skill_id,w.image_path,w.logo from deals as d inner join works as w inner join users as u inner join genders as g where d.user_id = u.user_id and d.work_id = w.work_id and u.gender_id = g.gender_id and d.deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                title = rs.getString(1);
                description = rs.getString(2);
                System.out.println(rs.getDate(6));
                user = new User(rs.getString(3),new Gender(rs.getInt(4), rs.getString(5)),rs.getDate(6),rs.getString(7));
                work = new Work(new Skill(rs.getInt(8)),rs.getString(10),rs.getString(9));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void getDetailCustomer() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select d.title,d.description,d.start_date,d.end_date,d.work_status_id,ws.name,d.payment_status_id,ps.name,w.skill_id,w.image_path,w.logo,u.name from deals as d inner join works as w inner join users as u inner join work_status as ws inner join payment_status as ps where d.work_id = w.work_id and w.user_id = u.user_id and d.work_status_id = ws.work_status_id and d.payment_status_id = ps.payment_status_id and deal_id = ?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                title = rs.getString(1);
                description = rs.getString(2);
                startDate = rs.getDate(3);
                endDate = rs.getDate(4);
                workStatus = new WorkStatus(rs.getInt(5), rs.getString(6));
                paymentStatus = new PaymentStatus(rs.getInt(7), rs.getString(8));
                work = new Work(new Skill(rs.getInt(9)), rs.getString(11), rs.getString(10), new User(rs.getString(12)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void updatePaymentStatus(Integer dealId, Integer paymentStatusId) {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update deals set payment_status_id = ? where deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, paymentStatusId);
            ps.setInt(2, dealId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static void updateWorkStatus(Integer dealId, Integer workStatusId) {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update deals set work_status_id = ? where deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, workStatusId);
            ps.setInt(2, dealId);
            
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void getDetail() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select d.title,d.description,d.start_date,d.end_date,d.work_status_id,ws.name,d.payment_status_id,ps.name,u.name,w.skill_id,w.logo,w.image_path from deals as d inner join works as w inner join users as u inner join work_status as ws inner join payment_status as ps where d.work_id = w.work_id and d.user_id = u.user_id and d.work_status_id = ws.work_status_id and ps.payment_status_id = d.payment_status_id  and deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                title = rs.getString(1);
                description = rs.getString(2);
                startDate = rs.getDate(3);
                endDate = rs.getDate(4);
                workStatus = new WorkStatus(rs.getInt(5), rs.getString(6));
                paymentStatus = new PaymentStatus(rs.getInt(7), rs.getString(8));
                user = new User(rs.getString(9));
                work = new Work(new Skill(rs.getInt(10)), rs.getString(11), rs.getString(12));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static ArrayList<Deal> getAllDealsAsCustomer(Integer requestedUser) {
        ArrayList<Deal> deals = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select d.deal_id,d.title,w.skill_id,w.image_path,w.logo,u.name from deals as d inner join works as w inner join users as u where d.work_id = w.work_id and w.user_id = u.user_id and d.user_id = ? and d.deal_status_id != 1";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, requestedUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                deals.add(new Deal(rs.getInt(1),rs.getString(2),new Work(new Skill(rs.getInt(3)), rs.getString(5), rs.getString(4),new User(rs.getString(6)))));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return deals;
    }

    public static ArrayList<Deal> getAllDeals(Integer requestedUser) {
        ArrayList<Deal> deals = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select d.deal_id,d.title,u.name,w.skill_id,w.logo,w.image_path from deals as d inner join works as w inner join users as u where d.work_id = w.work_id and d.user_id = u.user_id and d.deal_status_id != 1 and w.user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, requestedUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                deals.add(new Deal(rs.getInt(1),rs.getString(2),new User(rs.getString(3)),new Work(new Skill(rs.getInt(4)),rs.getString(5),rs.getString(6))));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return deals;
    }

    public static boolean okDeal(Integer dealId) {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update deals set deal_status_id=2 where deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            int val = ps.executeUpdate();
            if (val == 1)
                flag = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public void doneDeal() {
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "update deals set deal_status_id=4 where deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static boolean cencleDeal(Integer dealId) {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "delete from deals where deal_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, dealId);
            int val = ps.executeUpdate();
            if (val == 1)
                flag = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return flag;
    }

    public static ArrayList<Deal> collectRequestDeal(Integer requestedUser) {
        ArrayList<Deal> deals = new ArrayList<>();
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        try (Connection con = DriverManager.getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "select deal_id,d.title,u.name,w.skill_id,w.logo,w.image_path from deals as d inner join works as w inner join users as u where d.work_id = w.work_id and d.user_id = u.user_id and deal_status_id=1 and w.user_id=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, requestedUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                deals.add(new Deal(rs.getInt(1),rs.getString(2),new User(rs.getString(3)),new Work(new Skill(rs.getInt(4)),rs.getString(5),rs.getString(6))));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return deals;
    }

    public boolean requestDeal() {
        boolean flag = false;
        try {
            Class.forName(Database.driver);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }

        try (Connection con = DriverManager
                .getConnection(Database.driverURL,Database.driverUser,Database.driverPassword)) {
            String query = "insert into deals (work_id,user_id,title,description) value (?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, work.getWorkId());
            ps.setInt(2, user.getUserId());
            ps.setString(3, title);
            ps.setString(4,description);
            int val = ps.executeUpdate();
            if (val == 1) {
                flag = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

    // getter and setter
    public Integer getDealId() {
        return dealId;
    }

    public void setDealId(Integer dealId) {
        this.dealId = dealId;
    }

    public Work getWork() {
        return work;
    }

    public void setWork(Work work) {
        this.work = work;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Date getStartDate() {
        return startDate;
    }

    public void setStartDate(Date startDate) {
        this.startDate = startDate;
    }

    public Date getEndDate() {
        return endDate;
    }

    public void setEndDate(Date endDate) {
        this.endDate = endDate;
    }

    public Integer getDealAmount() {
        return dealAmount;
    }

    public void setDealAmount(Integer dealAmount) {
        this.dealAmount = dealAmount;
    }

    public PaymentStatus getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(PaymentStatus paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public WorkStatus getWorkStatus() {
        return workStatus;
    }

    public void setWorkStatus(WorkStatus workStatus) {
        this.workStatus = workStatus;
    }

    public DealStatus getDealStatus() {
        return dealStatus;
    }

    public void setDealStatus(DealStatus dealStatus) {
        this.dealStatus = dealStatus;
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
}
