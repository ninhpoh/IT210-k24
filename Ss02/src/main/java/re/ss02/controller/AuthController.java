package re.ss02.controller;

import javax.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import re.ss02.dao.UserDao;
import re.ss02.model.User;

@Controller
public class AuthController {

    private final UserDao userDao = new UserDao();

    @GetMapping("/bt03")
    public String loginPage() {
        return "bt03";
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session,
                          Model model) {
        User user = userDao.checkLogin(username, password);
        if (user != null) {
            session.setAttribute("loggedUser", user.getUsername());
            session.setAttribute("role", user.getRole());
            return "redirect:/order";
        } else {
            model.addAttribute("error", "Sai tài khoản hoặc mật khẩu!");
            return "bt03";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/bt03";
    }
}
