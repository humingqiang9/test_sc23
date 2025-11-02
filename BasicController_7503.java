import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class BasicController_7503 {
    
    @GetMapping("/basic-info")
    public String getBasicInfo() {
        return "Basic information from the Spring Boot application!";
    }
    
    @GetMapping("/check")
    public String checkStatus() {
        return "Health check passed!";
    }
}