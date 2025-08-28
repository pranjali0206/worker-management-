package models;

public class Role {
    // variable
    private Integer roleId;
    private String name;

    public static String[] types = {"Worker", "Customer"}; 

    // constructor
    public Role() {

    }

    public Role(Integer roleId) {
        this.roleId = roleId;
    }

    // getter and setter
    public Integer getRoleId() {
        return roleId;
    }

    public void setRoleId(Integer roleId) {
        this.roleId = roleId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
