package com.deepcare.deepcare.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.deepcare.deepcare.dto.LoginRequest;
import com.deepcare.deepcare.entity.User;
import com.deepcare.deepcare.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody LoginRequest loginRequest) {
        User user = userService.login(loginRequest.getUsername(), loginRequest.getPassword());
        Map<String, Object> response = new HashMap<>();
        if (user != null) {
            StpUtil.login(user.getId());
            response.put("code", 200);
            response.put("msg", "Login successful");
            response.put("token", StpUtil.getTokenValue());
        } else {
            response.put("code", 401);
            response.put("msg", "Invalid credentials");
        }
        return response;
    }

    @GetMapping("/{id}")
    public User getUserById(@PathVariable Integer id) {
        return userService.getUserById(id);
    }
}
