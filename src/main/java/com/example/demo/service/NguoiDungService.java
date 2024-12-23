package com.example.demo.service;

import com.example.demo.model.NguoiDung;
import com.example.demo.repository.NguoiDungRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class NguoiDungService {
    
    @Autowired
    private NguoiDungRepository nguoiDungRepository;
    
    public NguoiDung dangKy(NguoiDung nguoiDung) {
        // Kiểm tra username đã tồn tại chưa
        if (nguoiDungRepository.findByUsername(nguoiDung.getUsername()) != null) {
            return null;
        }
        
        // Set role mặc định là KHACH_HANG
        nguoiDung.setRole("KHACH_HANG");
        
        return nguoiDungRepository.save(nguoiDung);
    }
    
    public NguoiDung timTheoUsername(String username) {
        return nguoiDungRepository.findByUsername(username);
    }
    
    public long demTongNguoiDung() {
        return nguoiDungRepository.count();
    }

    public List<NguoiDung> layTatCaNguoiDung() {
        return nguoiDungRepository.findAll();
    }

    public void capNhatNguoiDung(NguoiDung nguoiDung) {
        NguoiDung existing = nguoiDungRepository.findById(nguoiDung.getId()).orElse(null);
        if (existing != null) {
            existing.setFullName(nguoiDung.getFullName());
            existing.setEmail(nguoiDung.getEmail());
            existing.setPhone(nguoiDung.getPhone());
            existing.setAddress(nguoiDung.getAddress());
            existing.setRole(nguoiDung.getRole());
            nguoiDungRepository.save(existing);
        }
    }

    public void xoaNguoiDung(Long id) {
        nguoiDungRepository.deleteById(id);
    }
} 