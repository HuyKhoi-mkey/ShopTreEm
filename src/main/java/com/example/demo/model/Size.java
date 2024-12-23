package com.example.demo.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.OneToMany;
import java.util.ArrayList;
import java.util.List;

@Entity
public class Size {
    @Id
    private String id;
    private String tenSize;
    private String kichThuoc;

    @OneToMany(mappedBy = "size")
    private List<SanPhamSize> sanPhamSizes = new ArrayList<>();

    // Getters and Setters
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getTenSize() {
        return tenSize;
    }

    public void setTenSize(String tenSize) {
        this.tenSize = tenSize;
    }

    public String getKichThuoc() {
        return kichThuoc;
    }

    public void setKichThuoc(String kichThuoc) {
        this.kichThuoc = kichThuoc;
    }

    public List<SanPhamSize> getSanPhamSizes() {
        return sanPhamSizes;
    }

    public void setSanPhamSizes(List<SanPhamSize> sanPhamSizes) {
        this.sanPhamSizes = sanPhamSizes;
    }
} 