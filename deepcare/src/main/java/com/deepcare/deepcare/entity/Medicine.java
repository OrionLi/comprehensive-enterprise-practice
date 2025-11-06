package com.deepcare.deepcare.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import java.io.Serializable;
import lombok.Data;

@Data
@TableName("medicine")
public class Medicine implements Serializable {

    private static final long serialVersionUID = 1L;

    @TableId(value = "medicine_id", type = IdType.AUTO)
    private Integer medicineId;

    private String genericName;

    private String indication;

    private String contraindication;

    private String dosage;

    private String interaction;
}
