package com.deepcare.deepcare.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.math.BigDecimal;
import lombok.Data;

@Data
@TableName("physiology")
public class Physiology implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "recordId", type = IdType.AUTO)
    private Integer recordId;

    private Integer userId;

    private String name;

    private Integer heartRate;

    private String bloodPressure;

    private BigDecimal bodyTemperature;

    private BigDecimal oxygenSaturation;

    private BigDecimal weight;

    private String measurementTime;
}
