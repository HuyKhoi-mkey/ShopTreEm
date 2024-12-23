package com.example.demo.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.context.annotation.SessionScope;
import com.example.demo.model.GioHang;

@Configuration
public class SessionConfig {
    
    @Bean
    @SessionScope
    public GioHang gioHang() {
        return new GioHang();
    }
} 