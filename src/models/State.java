package models;

public class State {
    // ********* variable **********
    private Integer stateId;
    private String name;

    // constructor
    public State() {
    }

    public State(Integer stateId) {
        this.stateId = stateId;
    }

    public State(String name) {
        this.name = name;
    }

    public State(Integer stateId, String name) {
        this.stateId = stateId;
        this.name = name;
    } 

    // getter and setter 
    public Integer getStateId() {
        return stateId;
    }

    public void setStateId(Integer stateId) {
        this.stateId = stateId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
