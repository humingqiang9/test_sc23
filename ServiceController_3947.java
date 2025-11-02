import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class ServiceController_3947 {
    
    @GetMapping("/service-info")
    public String getServiceInfo() {
        return "Service information from the Spring Boot application!";
    }
    
    @GetMapping("/available")
    public String isAvailable() {
        return "Service is available and responding!";
    }
}