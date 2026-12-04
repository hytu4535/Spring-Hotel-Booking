package com.hotel.service;

import com.hotel.model.PhongTrongDTO;
import com.hotel.model.Phong;
import com.hotel.model.LoaiPhong;
import com.hotel.repository.PhongRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class RoomSearchService {
    private final PhongRepository phongRepository;

    public RoomSearchService(PhongRepository phongRepository) {
        this.phongRepository = phongRepository;
    }

    @Transactional(readOnly = true)
    public List<PhongTrongDTO> findAvailable(Date checkIn, Date checkOut) {
        return phongRepository.findAvailable(checkIn, checkOut).stream()
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public PhongTrongDTO findDetails(int maPhong) {
        return phongRepository.findById(maPhong).map(this::toDto).orElse(null);
    }

    private PhongTrongDTO toDto(Phong room) {
        PhongTrongDTO dto = new PhongTrongDTO();
        dto.setMaPhong(room.getMaPhong());
        dto.setSoPhong(room.getSoPhong());
        dto.setTang(room.getTang());
        dto.setTenLoai(room.getLoaiPhong().getTenLoai());
        dto.setGiaPhong(room.getLoaiPhong().getGiaMacDinh());
        dto.setSucChua(room.getLoaiPhong().getSucChua());
        dto.setDienTich(room.getLoaiPhong().getDienTich());
        dto.setMoTa(room.getLoaiPhong().getMoTa());
        dto.setHinhAnh(resolveImagePath(room.getLoaiPhong()));
        return dto;
    }

    private String resolveImagePath(LoaiPhong roomType) {
        String imagePath = roomType.getHinhAnh();
        if (imagePath != null
                && !imagePath.isBlank()
                && !isLegacyImageName(imagePath)) {
            return imagePath;
        }

        return switch (roomType.getMaLoai()) {
            case 1 -> "/images/rooms/BlossomSuite/Room_6%20%287%29a_6129022bde6a6.jpeg";
            case 2 -> "/images/rooms/SignatureSuites/Room_3%20%285%29a_6129005564f1a.jpeg";
            case 3 -> "/images/rooms/SkyCornerSuites/Room_1%20%2814%29a_612901bc99234.jpeg";
            case 4 -> "/images/rooms/FamilyPremiumSuites/Room_2%20%2816%29a_612902bdd57f2.jpeg";
            default -> "/images/rooms/BlossomSuite/Room_6%20%287%29a_6129022bde6a6.jpeg";
        };
    }

    private boolean isLegacyImageName(String imagePath) {
        return imagePath.equalsIgnoreCase("standard.jpg")
                || imagePath.equalsIgnoreCase("deluxe.jpg")
                || imagePath.equalsIgnoreCase("suite.jpg");
    }

    @Transactional(readOnly = true)
    public List<PhongTrongDTO> findAll() {
        return phongRepository.findAll().stream()
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<PhongTrongDTO> findAll(int soKhach) {
        return findAll().stream()
                .filter(room -> room.getSucChua() >= soKhach)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<PhongTrongDTO> findAvailable(
            Date checkIn,
            Date checkOut,
            int soKhach
    ) {
        return findAvailable(checkIn, checkOut).stream()
                .filter(room -> room.getSucChua() >= soKhach)
                .collect(Collectors.toList());
    }

}
