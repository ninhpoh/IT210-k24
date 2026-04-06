package re.ss02.controller;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import re.ss02.dao.OrderDao;
import re.ss02.model.Order;

import java.util.List;

@Controller
public class OrderController {

    private final OrderDao orderDao = new OrderDao();

    @GetMapping("/order")
    public String showOrders(HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        List<Order> orders = orderDao.getOrders();
        model.addAttribute("orders", orders);

        ServletContext application = session.getServletContext();

        synchronized (application) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if (count == null) count = 0;
            count++;
            application.setAttribute("totalViewCount", count);
        }

        return "order";
    }
}
