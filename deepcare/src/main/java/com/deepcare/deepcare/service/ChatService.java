package com.deepcare.deepcare.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.deepcare.deepcare.entity.ChatHistory;
import com.deepcare.deepcare.mapper.ChatHistoryMapper;
//import org.springframework.ai.chat.model.ChatModel;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class ChatService extends ServiceImpl<ChatHistoryMapper, ChatHistory> {

    //@Autowired
    //private ChatModel chatModel;

    public ChatHistory sendMessage(Integer userId, String message) {
        // Save user message
        ChatHistory userMessage = new ChatHistory();
        userMessage.setUserId(userId);
        userMessage.setMessage(message);
        userMessage.setSenderType("user");
        userMessage.setTimestamp(LocalDateTime.now());
        save(userMessage);

        // Get AI response
        //String aiResponse = chatModel.call(message);
        String aiResponse = "This is a mock response.";

        // Save AI response
        ChatHistory aiMessage = new ChatHistory();
        aiMessage.setUserId(userId);
        aiMessage.setMessage(aiResponse);
        aiMessage.setSenderType("ai");
        aiMessage.setTimestamp(LocalDateTime.now());
        save(aiMessage);

        return aiMessage;
    }

    public List<ChatHistory> getChatHistory(Integer userId) {
        return lambdaQuery().eq(ChatHistory::getUserId, userId).orderByAsc(ChatHistory::getTimestamp).list();
    }
}
