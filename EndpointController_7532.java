import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class EndpointController_7532 {
    
    @GetMapping("/endpoint-info")
    public String getEndpointInfo() {
        return "Endpoint information from the Spring Boot application!";
    }
    
    @GetMapping("/status-report")
    public String statusReport() {
        return "Status report: All systems operational!";
    }
}