package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.Prescription;
import com.deepcare.deepcare.service.PrescriptionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/prescriptions")
public class PrescriptionController {

    @Autowired
    private PrescriptionService prescriptionService;

    @GetMapping
    public List<Prescription> getAllPrescriptions() {
        return prescriptionService.getAllPrescriptions();
    }

    @GetMapping("/{id}")
    public Prescription getPrescriptionById(@PathVariable Integer id) {
        return prescriptionService.getPrescriptionById(id);
    }

    @PostMapping
    public boolean savePrescription(@RequestBody Prescription prescription) {
        return prescriptionService.savePrescription(prescription);
    }

    @PutMapping
    public boolean updatePrescription(@RequestBody Prescription prescription) {
        return prescriptionService.updatePrescription(prescription);
    }

    @DeleteMapping("/{id}")
    public boolean deletePrescription(@PathVariable Integer id) {
        return prescriptionService.deletePrescription(id);
    }
}
