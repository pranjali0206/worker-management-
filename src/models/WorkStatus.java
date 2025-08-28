package models;

public class WorkStatus {
    // variable
    private Integer workStatusId;
    private String name;

    public static String[] STATUS = {"Inintiate","Half Complete Requested","Half Completed","Complete Requested","Completed"};

    // constructor
    public WorkStatus() {
    }

    public WorkStatus(Integer workStatusId, String name) {
        this.workStatusId = workStatusId;
        this.name = name;
    }

    // getter and setter
    public Integer getWorkStatusId() {
        return workStatusId;
    }

    public void setWorkStatusId(Integer workStatusId) {
        this.workStatusId = workStatusId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
