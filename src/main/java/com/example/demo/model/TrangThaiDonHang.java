package com.example.demo.model;

public enum TrangThaiDonHang {
    CHO_XAC_NHAN("Chờ xác nhận"),
    DA_XAC_NHAN("Đã xác nhận"),
    DANG_GIAO("Đang giao hàng"),
    DA_GIAO("Đã giao hàng"),
    DA_HUY("Đã hủy");
    
    private final String moTa;
    
    TrangThaiDonHang(String moTa) {
        this.moTa = moTa;
    }
    
    public String getMoTa() {
        return moTa;
    }
} 