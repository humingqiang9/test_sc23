import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class SimpleController_2694 {
    
    @GetMapping("/simple")
    public String getSimpleMessage() {
        return "This is a simple message from the Spring Boot controller!";
    }
    
    @GetMapping("/time")
    public String getCurrentTime() {
        return "Current server time endpoint";
    }
}