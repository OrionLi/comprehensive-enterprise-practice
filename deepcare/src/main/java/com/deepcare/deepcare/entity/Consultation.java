package com.deepcare.deepcare.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.time.LocalDateTime;
import lombok.Data;

@Data
@TableName("consultation")
public class Consultation implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "consultation_id", type = IdType.AUTO)
    private Integer consultationId;

    private Integer userId;

    private String name;

    private String symptomDescription;

    private String aiDiagnosis;

    private String doctorOpinion;

    private String status;

    private LocalDateTime creationTime;
}
