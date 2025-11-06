package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.Physiology;
import com.deepcare.deepcare.mapper.PhysiologyMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PhysiologyService extends ServiceImpl<PhysiologyMapper, Physiology> {

    public List<Physiology> getAllPhysiologyRecords() {
        return list();
    }

    public Physiology getPhysiologyRecordById(Integer id) {
        return getById(id);
    }

    public boolean savePhysiologyRecord(Physiology physiology) {
        return save(physiology);
    }

    public boolean updatePhysiologyRecord(Physiology physiology) {
        return updateById(physiology);
    }

    public boolean deletePhysiologyRecord(Integer id) {
        return removeById(id);
    }
}
