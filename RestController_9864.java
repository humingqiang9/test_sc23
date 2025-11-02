import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class RestController_9864 {
    
    @GetMapping("/rest-data")
    public String getRestData() {
        return "REST data from the Spring Boot controller!";
    }
    
    @GetMapping("/health-check")
    public String healthCheck() {
        return "Health check: Application is healthy!";
    }
}