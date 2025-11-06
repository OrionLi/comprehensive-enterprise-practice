package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.Physiology;
import com.deepcare.deepcare.service.PhysiologyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/physiology-records")
public class PhysiologyController {

    @Autowired
    private PhysiologyService physiologyService;

    @GetMapping
    public List<Physiology> getAllPhysiologyRecords() {
        return physiologyService.getAllPhysiologyRecords();
    }

    @GetMapping("/{id}")
    public Physiology getPhysiologyRecordById(@PathVariable Integer id) {
        return physiologyService.getPhysiologyRecordById(id);
    }

    @PostMapping
    public boolean savePhysiologyRecord(@RequestBody Physiology physiology) {
        return physiologyService.savePhysiologyRecord(physiology);
    }

    @PutMapping
    public boolean updatePhysiologyRecord(@RequestBody Physiology physiology) {
        return physiologyService.updatePhysiologyRecord(physiology);
    }

    @DeleteMapping("/{id}")
    public boolean deletePhysiologyRecord(@PathVariable Integer id) {
        return physiologyService.deletePhysiologyRecord(id);
    }
}
