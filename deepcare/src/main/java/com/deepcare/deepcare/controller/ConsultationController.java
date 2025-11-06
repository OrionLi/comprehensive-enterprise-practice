package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.Consultation;
import com.deepcare.deepcare.service.ConsultationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/consultations")
public class ConsultationController {

    @Autowired
    private ConsultationService consultationService;

    @GetMapping
    public List<Consultation> getAllConsultations() {
        return consultationService.getAllConsultations();
    }

    @GetMapping("/{id}")
    public Consultation getConsultationById(@PathVariable Integer id) {
        return consultationService.getConsultationById(id);
    }

    @PostMapping
    public boolean saveConsultation(@RequestBody Consultation consultation) {
        return consultationService.saveConsultation(consultation);
    }

    @PutMapping
    public boolean updateConsultation(@RequestBody Consultation consultation) {
        return consultationService.updateConsultation(consultation);
    }

    @DeleteMapping("/{id}")
    public boolean deleteConsultation(@PathVariable Integer id) {
        return consultationService.deleteConsultation(id);
    }
}
