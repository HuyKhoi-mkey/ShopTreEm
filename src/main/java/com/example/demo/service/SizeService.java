package com.example.demo.service;

import com.example.demo.model.Size;
import com.example.demo.repository.SizeRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class SizeService {
    
    @Autowired
    private SizeRepository sizeRepository;
    
    public List<Size> layTatCaSize() {
        return sizeRepository.findAll();
    }
    
    public Size laySizeTheoId(String id) {
        return sizeRepository.findById(id).orElse(null);
    }
} 