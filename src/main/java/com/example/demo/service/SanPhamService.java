package com.example.demo.service;

import com.example.demo.model.SanPham;
import com.example.demo.repository.SanPhamRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class SanPhamService {
    
    @Autowired
    private SanPhamRepository sanPhamRepository;
    
    public List<SanPham> layTatCaSanPham() {
        return sanPhamRepository.findAll();
    }
    
    public SanPham laySanPhamTheoId(Long id) {
        return sanPhamRepository.findById(id).orElse(null);
    }
    
    public List<SanPham> laySanPhamTheoDanhMuc(Long danhMucId) {
        return sanPhamRepository.findAll().stream()
                .filter(sp -> sp.getDanhMuc().getId().equals(danhMucId))
                .collect(Collectors.toList());
    }
    
    public long demTongSanPham() {
        return sanPhamRepository.count();
    }
    
    public SanPham luuSanPham(SanPham sanPham) {
        return sanPhamRepository.save(sanPham);
    }
    
    public void xoaSanPham(Long id) {
        sanPhamRepository.deleteById(id);
    }
} 