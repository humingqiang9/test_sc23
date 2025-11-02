import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class BasicRestController_1473 {
    
    @GetMapping("/basic-rest")
    public String getBasicRest() {
        return "Basic REST response from Spring Boot!";
    }
    
    @GetMapping("/system-status")
    public String systemStatus() {
        return "System status: All good!";
    }
}