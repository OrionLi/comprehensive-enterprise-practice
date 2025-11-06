package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.Medicine;
import com.deepcare.deepcare.service.MedicineService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/medicines")
public class MedicineController {

    @Autowired
    private MedicineService medicineService;

    @GetMapping
    public List<Medicine> getAllMedicines() {
        return medicineService.getAllMedicines();
    }

    @GetMapping("/{id}")
    public Medicine getMedicineById(@PathVariable Integer id) {
        return medicineService.getMedicineById(id);
    }

    @PostMapping
    public boolean saveMedicine(@RequestBody Medicine medicine) {
        return medicineService.saveMedicine(medicine);
    }

    @PutMapping
    public boolean updateMedicine(@RequestBody Medicine medicine) {
        return medicineService.updateMedicine(medicine);
    }

    @DeleteMapping("/{id}")
    public boolean deleteMedicine(@PathVariable Integer id) {
        return medicineService.deleteMedicine(id);
    }
}
