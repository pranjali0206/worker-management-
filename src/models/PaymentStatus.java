package models;

public class PaymentStatus {
    // variable
    private Integer paymentStatusId;
    private String name;

    public static String[] STATUS = {"Pending","Half Complete Requested","Half Completed","Complete Requested","Completed"};

    // constructor
    public PaymentStatus() {
    }

    public PaymentStatus(Integer paymentStatusId, String name) {
        this.paymentStatusId = paymentStatusId;
        this.name = name;
    }

    // getter and setter
    public Integer getPaymentStatusId() {
        return paymentStatusId;
    }

    public void setPaymentStatusId(Integer paymentStatusId) {
        this.paymentStatusId = paymentStatusId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }
}
