package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.Consultation;
import com.deepcare.deepcare.mapper.ConsultationMapper;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ConsultationService extends ServiceImpl<ConsultationMapper, Consultation> {

    public List<Consultation> getAllConsultations() {
        return list();
    }

    public Consultation getConsultationById(Integer id) {
        return getById(id);
    }

    public boolean saveConsultation(Consultation consultation) {
        return save(consultation);
    }

    public boolean updateConsultation(Consultation consultation) {
        return updateById(consultation);
    }

    public boolean deleteConsultation(Integer id) {
        return removeById(id);
    }
}
