package cn.ecommerce.model;

public class Payment {
    private int userId;
    private double amount;
    private String paymentMethod;
    private String billingAddress;

    public Payment(int userId, double amount, String paymentMethod, String billingAddress) {
        this.userId = userId;
        this.amount = amount;
        this.paymentMethod = paymentMethod;
        this.billingAddress = billingAddress;
    }

    public int getUserId() {
        return userId;
    }

    public double getAmount() {
        return amount;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public String getBillingAddress() {
        return billingAddress;
    }
}
