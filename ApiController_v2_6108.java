import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class ApiController_v2_6108 {
    
    @GetMapping("/api-info")
    public String getApiInfo() {
        return "API information from the updated Spring Boot controller!";
    }
    
    @GetMapping("/ready-check")
    public String readyCheck() {
        return "Ready check: Service is operational!";
    }
}