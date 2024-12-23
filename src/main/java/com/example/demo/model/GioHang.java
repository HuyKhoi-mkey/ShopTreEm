package com.example.demo.model;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class GioHang {
    private List<ChiTietGioHang> danhSachSanPham = new ArrayList<>();
    
    public void themSanPham(SanPham sanPham, int soLuong, String sizeId, BigDecimal gia) {
        ChiTietGioHang chiTiet = danhSachSanPham.stream()
                .filter(item -> item.getSanPham().getId().equals(sanPham.getId()) 
                        && item.getSize().getId().equals(sizeId))
                .findFirst()
                .orElse(null);

        if (chiTiet != null) {
            chiTiet.setSoLuong(chiTiet.getSoLuong() + soLuong);
        } else {
            chiTiet = new ChiTietGioHang();
            chiTiet.setSanPham(sanPham);
            chiTiet.setSoLuong(soLuong);
            chiTiet.setDonGia(gia);
            Size size = sanPham.getSanPhamSizes().stream()
                    .filter(s -> s.getSize().getId().equals(sizeId))
                    .map(SanPhamSize::getSize)
                    .findFirst()
                    .orElse(null);
            chiTiet.setSize(size);
            danhSachSanPham.add(chiTiet);
        }
    }
    
    public void xoaSanPham(Long sanPhamId) {
        danhSachSanPham.removeIf(item -> item.getSanPham().getId().equals(sanPhamId));
    }
    
    public void capNhatSoLuong(Long sanPhamId, int soLuong) {
        danhSachSanPham.stream()
                .filter(item -> item.getSanPham().getId().equals(sanPhamId))
                .findFirst()
                .ifPresent(item -> item.setSoLuong(soLuong));
    }
    
    public BigDecimal getTongTien() {
        return danhSachSanPham.stream()
                .map(ChiTietGioHang::getThanhTien)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }
    
    public int getTongSoLuong() {
        return danhSachSanPham.stream()
                .mapToInt(ChiTietGioHang::getSoLuong)
                .sum();
    }
    
    public List<ChiTietGioHang> getDanhSachSanPham() {
        return danhSachSanPham;
    }
} 