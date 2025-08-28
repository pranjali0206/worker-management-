package models;

public class DealStatus {
    // variable
    private Integer dealStatusId;
    private String name;

    // constructor
    public DealStatus() {

    }

    // getter and setter
    public Integer getDealStatusId() {
        return dealStatusId;
    }

    public void setDealStatusId(Integer dealStatusId) {
        this.dealStatusId = dealStatusId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
