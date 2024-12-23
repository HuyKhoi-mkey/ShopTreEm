package com.example.demo.service;

import com.example.demo.model.SanPhamSize;
import com.example.demo.repository.SanPhamSizeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SanPhamSizeService {
    
    @Autowired
    private SanPhamSizeRepository sanPhamSizeRepository;
    
    public List<SanPhamSize> laySizesTheoSanPham(Long sanPhamId) {
        return sanPhamSizeRepository.findBySanPhamId(sanPhamId);
    }
    
    public SanPhamSize laySanPhamSize(Long sanPhamId, String sizeId) {
        return sanPhamSizeRepository.findBySanPhamIdAndSizeId(sanPhamId, sizeId);
    }
} 