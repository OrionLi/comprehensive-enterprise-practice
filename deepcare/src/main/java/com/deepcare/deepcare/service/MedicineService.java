package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.Medicine;
import com.deepcare.deepcare.mapper.MedicineMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MedicineService extends ServiceImpl<MedicineMapper, Medicine> {

    public List<Medicine> getAllMedicines() {
        return list();
    }

    public Medicine getMedicineById(Integer id) {
        return getById(id);
    }

    public boolean saveMedicine(Medicine medicine) {
        return save(medicine);
    }

    public boolean updateMedicine(Medicine medicine) {
        return updateById(medicine);
    }

    public boolean deleteMedicine(Integer id) {
        return removeById(id);
    }
}
