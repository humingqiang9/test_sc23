import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RequestMapping;

@RestController
@RequestMapping("/api")
public class ApiController_5928 {
    
    @GetMapping("/data-info")
    public String getDataInfo() {
        return "This is sample data information from the API controller!";
    }
    
    @GetMapping("/status-check")
    public String statusCheck() {
        return "API is running and healthy!";
    }
}