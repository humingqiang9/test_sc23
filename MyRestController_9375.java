import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class MyRestController_9375 {
    
    @GetMapping("/rest-info")
    public String getRestInfo() {
        return "Information from the Spring Boot REST controller!";
    }
    
    @GetMapping("/alive")
    public String isAlive() {
        return "Service is alive and responding!";
    }
}