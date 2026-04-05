package ra.edu.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import ra.edu.utils.InputMethod;

@Controller
public class HomeController {
    //    DI
//    @Autowired
    private InputMethod inputMethod;
    //    @Autowired
//    public void setInputMethod(InputMethod inputMethod) {
//        this.inputMethod = inputMethod;
//    }
    public HomeController(InputMethod inputMethod) {
        this.inputMethod = inputMethod;
    }
    @GetMapping("/")
    public String defaultPage() {
        return "home"; // Spring sẽ tìm home.jsp trong /views/
    }

    @GetMapping ("/home")// xử lý theo phương thức GET
    public String homePage(){
        System.out.println("input : "+inputMethod.getString());
        return "home";
    }

    @GetMapping("/about")
    public String aboutPage(){
        System.out.println("input : "+inputMethod.getString());
        return "about";
    }

    @GetMapping("/product")
    public String productPage(){
        System.out.println("input : "+inputMethod.getString());
        return "product";
    }

    @GetMapping("/bt01")
    public String bt01Page(){
        System.out.println("input : "+inputMethod.getString());
        return "bt01";
    }

    @GetMapping("/bt02")
    public String bt02Page(){
        System.out.println("input : "+inputMethod.getString());
        return "bt02";
    }

    @GetMapping("/bt03")
    public String bt03Page(){
        System.out.println("input : "+inputMethod.getString());
        return "bt03";
    }

    @GetMapping("/bt04")
    public String bt04Page(){
        System.out.println("input : "+inputMethod.getString());
        return "bt04";
    }
}