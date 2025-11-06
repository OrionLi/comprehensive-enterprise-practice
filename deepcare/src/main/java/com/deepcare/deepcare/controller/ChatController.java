package com.deepcare.deepcare.controller;

import com.deepcare.deepcare.dto.ChatMessageRequest;
import com.deepcare.deepcare.entity.ChatHistory;
import com.deepcare.deepcare.service.ChatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/chat")
public class ChatController {

    @Autowired
    private ChatService chatService;

    @PostMapping("/send")
    public ChatHistory sendMessage(@RequestBody ChatMessageRequest request) {
        return chatService.sendMessage(request.getUserId(), request.getMessage());
    }

    @GetMapping("/history/{userId}")
    public List<ChatHistory> getChatHistory(@PathVariable Integer userId) {
        return chatService.getChatHistory(userId);
    }
}
