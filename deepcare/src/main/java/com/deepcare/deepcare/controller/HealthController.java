package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.Health;
import com.deepcare.deepcare.service.HealthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/health-records")
public class HealthController {

    @Autowired
    private HealthService healthService;

    @GetMapping
    public List<Health> getAllHealthRecords() {
        return healthService.getAllHealthRecords();
    }

    @GetMapping("/{id}")
    public Health getHealthRecordById(@PathVariable Integer id) {
        return healthService.getHealthRecordById(id);
    }

    @PostMapping
    public boolean saveHealthRecord(@RequestBody Health health) {
        return healthService.saveHealthRecord(health);
    }

    @PutMapping
    public boolean updateHealthRecord(@RequestBody Health health) {
        return healthService.updateHealthRecord(health);
    }

    @DeleteMapping("/{id}")
    public boolean deleteHealthRecord(@PathVariable Integer id) {
        return healthService.deleteHealthRecord(id);
    }
}
