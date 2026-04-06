package re.ss02.model;

import java.util.Date;

public class Order {
    private String orderId;
    private String productName;
    private double totalPrice;
    private Date orderDate;

    public Order(String orderId, String productName, double totalPrice, Date orderDate) {
        this.orderId = orderId;
        this.productName = productName;
        this.totalPrice = totalPrice;
        this.orderDate = orderDate;
    }

    // Getter & Setter
    public String getOrderId() { return orderId; }
    public String getProductName() { return productName; }
    public double getTotalPrice() { return totalPrice; }
    public Date getOrderDate() { return orderDate; }
}
