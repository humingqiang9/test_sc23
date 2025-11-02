import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class ExampleController_9514 {
    
    @GetMapping("/greeting")
    public String getGreeting() {
        return "Welcome to our Spring Boot application!";
    }
    
    @GetMapping("/data")
    public String getData() {
        return "Sample data from the controller";
    }
}