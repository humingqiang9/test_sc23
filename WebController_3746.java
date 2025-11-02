import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class WebController_3746 {
    
    @GetMapping("/home")
    public String getHomePage() {
        return "Welcome to the home page of our Spring Boot application!";
    }
    
    @GetMapping("/about")
    public String getAboutInfo() {
        return "About our Spring Boot application";
    }
}