import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class SpringController_6821 {
    
    @GetMapping("/spring-data")
    public String getSpringData() {
        return "Data from the Spring Boot application!";
    }
    
    @GetMapping("/up")
    public String isUp() {
        return "Service is up and running!";
    }
}