import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class HelloController_4186 {
    
    @GetMapping("/hello-world")
    public String getHelloWorld() {
        return "Hello, World! This is a Spring Boot REST controller!";
    }
    
    @GetMapping("/ready")
    public String isReady() {
        return "Application is ready and running!";
    }
}