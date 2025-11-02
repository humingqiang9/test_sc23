import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class AppController_8216 {
    
    @GetMapping("/app-info")
    public String getAppInfo() {
        return "Application information from Spring Boot!";
    }
    
    @GetMapping("/active")
    public String isActive() {
        return "Service is active and operational!";
    }
}