package com.example.demo.service;

import com.example.demo.model.DonHang;
import com.example.demo.model.TrangThaiDonHang;
import com.example.demo.repository.DonHangRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class DonHangService {

    @Autowired
    private DonHangRepository donHangRepository;

    public List<DonHang> layTatCaDonHang() {
        return donHangRepository.findAll();
    }

    public List<DonHang> layDonHangTheoNguoiDung(Long userId) {
        return donHangRepository.findAll().stream()
                .filter(dh -> dh.getNguoiDung().getId().equals(userId))
                .collect(Collectors.toList());
    }

    public DonHang layDonHangTheoId(Long id) {
        return donHangRepository.findById(id).orElse(null);
    }

    public boolean capNhatTrangThai(Long donHangId, TrangThaiDonHang trangThaiMoi, boolean isAdmin) {
        DonHang donHang = donHangRepository.findById(donHangId).orElse(null);
        if (donHang != null) {
            if (isValidStatusTransition(donHang.getTrangThai(), trangThaiMoi, isAdmin)) {
                donHang.setTrangThai(trangThaiMoi);
                donHangRepository.save(donHang);
                return true;
            }
        }
        return false;
    }

    private boolean isValidStatusTransition(TrangThaiDonHang trangThaiCu, TrangThaiDonHang trangThaiMoi, boolean isAdmin) {
        if (isAdmin) {
            // Admin có thể thực hiện các thao tác:
            switch (trangThaiCu) {
                case CHO_XAC_NHAN:
                    // Từ chờ xác nhận có thể: xác nhận hoặc hủy
                    return trangThaiMoi == TrangThaiDonHang.DA_XAC_NHAN 
                        || trangThaiMoi == TrangThaiDonHang.DA_HUY;
                case DA_XAC_NHAN:
                    // Từ đã xác nhận có thể: chuyển sang đang giao hoặc thu hồi về chờ xác nhận hoặc hủy
                    return trangThaiMoi == TrangThaiDonHang.DANG_GIAO 
                        || trangThaiMoi == TrangThaiDonHang.CHO_XAC_NHAN
                        || trangThaiMoi == TrangThaiDonHang.DA_HUY;
                case DANG_GIAO:
                    // Từ đang giao có thể: chuyển sang đã giao ho���c thu hồi về đã xác nhận
                    return trangThaiMoi == TrangThaiDonHang.DA_GIAO 
                        || trangThaiMoi == TrangThaiDonHang.DA_XAC_NHAN;
                case DA_GIAO:
                    // Từ đã giao có thể: thu hồi về đang giao
                    return trangThaiMoi == TrangThaiDonHang.DANG_GIAO;
                case DA_HUY:
                    // Từ đã hủy có thể: khôi phục về chờ xác nhận
                    return trangThaiMoi == TrangThaiDonHang.CHO_XAC_NHAN;
                default:
                    return false;
            }
        } else {
            // Người dùng chỉ có thể hủy đơn khi đang chờ xác nhận
            return trangThaiCu == TrangThaiDonHang.CHO_XAC_NHAN 
                && trangThaiMoi == TrangThaiDonHang.DA_HUY;
        }
    }

    public void huyDonHang(Long donHangId, Long userId) {
        DonHang donHang = donHangRepository.findById(donHangId).orElse(null);
        if (donHang != null && donHang.getNguoiDung().getId().equals(userId)) {
            capNhatTrangThai(donHangId, TrangThaiDonHang.DA_HUY, false);
        }
    }

    public DonHang luuDonHang(DonHang donHang) {
        return donHangRepository.save(donHang);
    }

    public long demDonHangMoi() {
        return donHangRepository.findAll().stream()
                .filter(dh -> dh.getTrangThai() == TrangThaiDonHang.CHO_XAC_NHAN)
                .count();
    }

    public BigDecimal tinhDoanhThuThang() {
        LocalDateTime startOfMonth = LocalDateTime.now().withDayOfMonth(1).withHour(0).withMinute(0);
        return donHangRepository.findAll().stream()
                .filter(dh -> dh.getNgayDat().isAfter(startOfMonth))
                .filter(dh -> dh.getTrangThai() == TrangThaiDonHang.DA_GIAO)
                .map(DonHang::getTongTien)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public BigDecimal tinhDoanhThuNam() {
        LocalDateTime startOfYear = LocalDateTime.now().withDayOfYear(1).withHour(0).withMinute(0);
        return donHangRepository.findAll().stream()
                .filter(dh -> dh.getNgayDat().isAfter(startOfYear))
                .filter(dh -> dh.getTrangThai() == TrangThaiDonHang.DA_GIAO)
                .map(DonHang::getTongTien)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public Map<String, BigDecimal> thongKeDoanhThuTheoThang() {
        int year = LocalDateTime.now().getYear();
        Map<String, BigDecimal> thongKe = new LinkedHashMap<>();
        
        for (int month = 1; month <= 12; month++) {
            LocalDateTime startOfMonth = LocalDateTime.of(year, month, 1, 0, 0);
            LocalDateTime endOfMonth = startOfMonth.plusMonths(1).minusSeconds(1);
            
            BigDecimal doanhThu = donHangRepository.findAll().stream()
                    .filter(dh -> dh.getNgayDat().isAfter(startOfMonth) && dh.getNgayDat().isBefore(endOfMonth))
                    .filter(dh -> dh.getTrangThai() == TrangThaiDonHang.DA_GIAO)
                    .map(DonHang::getTongTien)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            thongKe.put("Tháng " + month, doanhThu);
        }
        return thongKe;
    }

    public Map<Integer, BigDecimal> thongKeDoanhThuTheoNam() {
        int currentYear = LocalDateTime.now().getYear();
        Map<Integer, BigDecimal> thongKe = new LinkedHashMap<>();
        
        for (int year = currentYear - 4; year <= currentYear; year++) {
            LocalDateTime startOfYear = LocalDateTime.of(year, 1, 1, 0, 0);
            LocalDateTime endOfYear = startOfYear.plusYears(1).minusSeconds(1);
            
            BigDecimal doanhThu = donHangRepository.findAll().stream()
                    .filter(dh -> dh.getNgayDat().isAfter(startOfYear) && dh.getNgayDat().isBefore(endOfYear))
                    .filter(dh -> dh.getTrangThai() == TrangThaiDonHang.DA_GIAO)
                    .map(DonHang::getTongTien)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
            
            thongKe.put(year, doanhThu);
        }
        return thongKe;
    }
} 