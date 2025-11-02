import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class DemoController_4891 {
    
    @GetMapping("/welcome")
    public String welcome() {
        return "Welcome to our demo Spring Boot application!";
    }
    
    @GetMapping("/health")
    public String healthCheck() {
        return "Application is running healthy!";
    }
}