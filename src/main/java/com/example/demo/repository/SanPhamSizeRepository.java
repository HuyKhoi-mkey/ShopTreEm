package com.example.demo.repository;

import com.example.demo.model.SanPhamSize;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface SanPhamSizeRepository extends JpaRepository<SanPhamSize, Long> {
    List<SanPhamSize> findBySanPhamId(Long sanPhamId);
    SanPhamSize findBySanPhamIdAndSizeId(Long sanPhamId, String sizeId);
} 