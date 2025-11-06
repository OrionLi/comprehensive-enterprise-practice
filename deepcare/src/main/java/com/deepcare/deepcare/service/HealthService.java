package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.Health;
import com.deepcare.deepcare.mapper.HealthMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class HealthService extends ServiceImpl<HealthMapper, Health> {

    public List<Health> getAllHealthRecords() {
        return list();
    }

    public Health getHealthRecordById(Integer id) {
        return getById(id);
    }

    public boolean saveHealthRecord(Health health) {
        return save(health);
    }

    public boolean updateHealthRecord(Health health) {
        return updateById(health);
    }

    public boolean deleteHealthRecord(Integer id) {
        return removeById(id);
    }
}
