package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.example.demo.repository.NguoiDungRepository;
import com.example.demo.model.NguoiDung;

@Service
public class AuthService {
    
    @Autowired
    private NguoiDungRepository nguoiDungRepository;
    
    public NguoiDung login(String username, String password) {
        NguoiDung nguoiDung = nguoiDungRepository.findByUsername(username);
        if (nguoiDung != null && nguoiDung.getPassword().equals(password)) {
            return nguoiDung;
        }
        return null;
    }
} 