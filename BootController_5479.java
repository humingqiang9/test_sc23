import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class BootController_5479 {
    
    @GetMapping("/boot-info")
    public String getBootInfo() {
        return "Information from the Spring Boot application!";
    }
    
    @GetMapping("/running")
    public String isRunning() {
        return "Application is running successfully!";
    }
}