package re.ss02.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import re.ss02.dao.StudentDao;

@Controller
public class HomeController {
    private final StudentDao studentDao = new StudentDao();

    @GetMapping("/")
    public String showHomePage() {
        return "bt01";
    }

    @GetMapping("/bt01")
    public String bt01() {
        return "bt01";
    }

    @GetMapping("/bt02")
    public String bt02(Model model) {
        model.addAttribute("students", studentDao.getAllStudents());
        return "bt02";
    }
    @GetMapping("/bt03s")
    public String bt03() {
        return "bt03";
    }
}
