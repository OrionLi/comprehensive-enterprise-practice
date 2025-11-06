package com.deepcare.deepcare;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@MapperScan("com.deepcare.deepcare.mapper")
public class DeepcareApplication {

    public static void main(String[] args) {
        SpringApplication.run(DeepcareApplication.class, args);
    }

}
