package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.entity.ImageAnalysis;
import com.deepcare.deepcare.service.ImageAnalysisService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/image-analysis")
public class ImageAnalysisController {

    @Autowired
    private ImageAnalysisService imageAnalysisService;

    @PostMapping("/upload")
    public ImageAnalysis uploadAndAnalyzeImage(@RequestParam("file") MultipartFile file,
                                                 @RequestParam("modelType") String modelType,
                                                 @RequestParam("userId") Integer userId) throws IOException {
        return imageAnalysisService.analyzeImage(file, modelType, userId);
    }

    @GetMapping("/history/{userId}")
    public List<ImageAnalysis> getAnalysisHistory(@PathVariable Integer userId) {
        return imageAnalysisService.getHistory(userId);
    }
}
