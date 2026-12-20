package enterprise_web_platform.service;

import org.springframework.stereotype.Service;

@Service
public class HealthService {

    public String getHealthStatus() {
        return "Enterprise Web Platform is running!";
    }
}