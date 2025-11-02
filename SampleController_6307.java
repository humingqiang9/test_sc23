import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class SampleController_6307 {
    
    @GetMapping("/test")
    public String testEndpoint() {
        return "This is a test endpoint in our Spring Boot application!";
    }
    
    @GetMapping("/version")
    public String getVersion() {
        return "API Version 1.0";
    }
}