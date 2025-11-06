package com.deepcare.deepcare.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import java.time.LocalDate;
import lombok.Data;

@Data
@TableName("health")
public class Health implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "record_id", type = IdType.AUTO)
    private Integer recordId;

    private Integer userId;

    private String name;

    private LocalDate birthDate;

    private String bloodType;

    private String chronicDiseaseHist;

    private String allergyHistory;

    private String geneticRisk;
}
