package com.example.demo.repository;

import com.example.demo.model.ChiTietDonHang;
import com.example.demo.model.DonHang;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ChiTietDonHangRepository extends JpaRepository<ChiTietDonHang, Long> {
    List<ChiTietDonHang> findByDonHang(DonHang donHang);
} 