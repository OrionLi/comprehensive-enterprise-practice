package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.dto.ChangePasswordRequest;
import com.deepcare.deepcare.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/settings")
public class SettingsController {

    @Autowired
    private UserService userService;

    @PostMapping("/change-password")
    public Map<String, Object> changePassword(@RequestBody ChangePasswordRequest request) {
        boolean success = userService.changePassword(request.getUserId(), request.getOldPassword(), request.getNewPassword());
        Map<String, Object> response = new HashMap<>();
        if (success) {
            response.put("code", 200);
            response.put("msg", "Password changed successfully");
        } else {
            response.put("code", 400);
            response.put("msg", "Failed to change password");
        }
        return response;
    }
}
