package re.ss02.dao;

import re.ss02.model.Order;
import java.util.*;

public class OrderDao {
    public List<Order> getOrders() {
        List<Order> orders = new ArrayList<>();
        orders.add(new Order("DH001", "Laptop Dell", 15000000, new Date()));
        orders.add(new Order("DH002", "Chuột Logitech", 350000, new Date()));
        orders.add(new Order("DH003", "Bàn phím cơ", 1200000, new Date()));
        orders.add(new Order("DH004", "Tai nghe Sony", 2200000, new Date()));
        return orders;
    }
}
