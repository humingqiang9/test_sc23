import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class RestApiController_8159 {
    
    @GetMapping("/users")
    public String getUsers() {
        return "List of users from the Spring Boot REST API!";
    }
    
    @GetMapping("/ping")
    public String ping() {
        return "Pong! API is responsive.";
    }
}