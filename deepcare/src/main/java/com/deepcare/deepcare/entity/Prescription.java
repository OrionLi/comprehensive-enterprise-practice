package com.deepcare.deepcare.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

@Data
@TableName("prescription")
public class Prescription implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "prescriptionId", type = IdType.AUTO)
    private Integer prescriptionId;

    private Integer consultationId;

    private String medicineId;

    private String dosage;

    private Integer supplyDay;

    private String notes;

    private String creationTime;
}
