package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.Prescription;
import com.deepcare.deepcare.mapper.PrescriptionMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PrescriptionService extends ServiceImpl<PrescriptionMapper, Prescription> {

    public List<Prescription> getAllPrescriptions() {
        return list();
    }

    public Prescription getPrescriptionById(Integer id) {
        return getById(id);
    }

    public boolean savePrescription(Prescription prescription) {
        return save(prescription);
    }

    public boolean updatePrescription(Prescription prescription) {
        return updateById(prescription);
    }

    public boolean deletePrescription(Integer id) {
        return removeById(id);
    }
}
