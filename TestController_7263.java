import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class TestController_7263 {
    
    @GetMapping("/message")
    public String getMessage() {
        return "This is a test message from the Spring Boot controller!";
    }
    
    @GetMapping("/info")
    public String getInfo() {
        return "Information endpoint is working!";
    }
}