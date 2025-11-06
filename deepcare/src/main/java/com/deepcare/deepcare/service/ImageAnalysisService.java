package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.ImageAnalysis;
import com.deepcare.deepcare.mapper.ImageAnalysisMapper;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class ImageAnalysisService extends ServiceImpl<ImageAnalysisMapper, ImageAnalysis> {

    private static final String UPLOAD_DIR = "uploads/";

    public ImageAnalysis analyzeImage(MultipartFile file, String modelType, Integer userId) throws IOException {
        // Save the file
        Path uploadPath = Paths.get(UPLOAD_DIR);
        if (!Files.exists(uploadPath)) {
            Files.createDirectories(uploadPath);
        }
        Path filePath = uploadPath.resolve(file.getOriginalFilename());
        Files.write(filePath, file.getBytes());

        // Mock AI analysis
        String result = "Mock analysis result for " + modelType;

        // Save analysis record
        ImageAnalysis analysis = new ImageAnalysis();
        analysis.setUserId(userId);
        analysis.setImagePath(filePath.toString());
        analysis.setModelType(modelType);
        analysis.setResult(result);
        analysis.setAnalysisTime(LocalDateTime.now());
        save(analysis);

        return analysis;
    }

    public List<ImageAnalysis> getHistory(Integer userId) {
        return lambdaQuery().eq(ImageAnalysis::getUserId, userId).list();
    }
}
