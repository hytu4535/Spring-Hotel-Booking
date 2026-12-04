package com.hotel.controller.staff;

import com.hotel.dto.PhongRequestDTO;
import com.hotel.dto.PhongResponseDTO;
import com.hotel.service.DichVuService;
import com.hotel.service.KhachHangService;
import com.hotel.service.LoaiPhongService;
import com.hotel.service.PhongService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Locale;

/**
 * Staff-facing read screens. Mutating operations remain in the admin area.
 */
@Controller
public class StaffFeatureController {
    private final LoaiPhongService loaiPhongService;
    private final PhongService phongService;
    private final DichVuService dichVuService;
    private final KhachHangService khachHangService;

    public StaffFeatureController(LoaiPhongService loaiPhongService, PhongService phongService,
                                  DichVuService dichVuService, KhachHangService khachHangService) {
        this.loaiPhongService = loaiPhongService;
        this.phongService = phongService;
        this.dichVuService = dichVuService;
        this.khachHangService = khachHangService;
    }

    @GetMapping("/staff/loai-phong")
    public String roomTypes(@RequestParam(required = false) String tenLoai, Model model) {
        model.addAttribute("tenLoai", tenLoai == null ? "" : tenLoai);
        model.addAttribute("loaiPhongList", loaiPhongService.searchLoaiPhong(tenLoai));
        return "staff/loai-phong";
    }

    @GetMapping("/staff/phong")
    public String rooms(@RequestParam(required = false) String soPhong, Model model) {
        prepareRoomList(soPhong, model);
        model.addAttribute("phongForm", new PhongRequestDTO(null, null, null, null));
        model.addAttribute("formAction", "/staff/phong/create");
        model.addAttribute("openPhongModal", false);
        return "staff/phong";
    }

    @PostMapping("/staff/phong/create")
    public String createRoom(@Valid @ModelAttribute("phongForm") PhongRequestDTO request,
                             BindingResult bindingResult, Model model,
                             RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            prepareRoomList(null, model);
            model.addAttribute("formAction", "/staff/phong/create");
            model.addAttribute("openPhongModal", true);
            return "staff/phong";
        }
        try {
            phongService.createPhong(request);
            redirectAttributes.addFlashAttribute("successMessage", "Thêm mới phòng thành công!");
        } catch (RuntimeException e) {
            if (addRoomBusinessFieldError(bindingResult, e)) {
                prepareRoomList(null, model);
                model.addAttribute("formAction", "/staff/phong/create");
                model.addAttribute("openPhongModal", true);
                return "staff/phong";
            }
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/staff/phong";
    }

    @PostMapping("/staff/phong/edit/{id}")
    public String updateRoom(@PathVariable Integer id,
                             @Valid @ModelAttribute("phongForm") PhongRequestDTO request,
                             BindingResult bindingResult, Model model,
                             RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            prepareRoomList(null, model);
            model.addAttribute("formAction", "/staff/phong/edit/" + id);
            model.addAttribute("openPhongModal", true);
            return "staff/phong";
        }
        try {
            phongService.updatePhong(id, request);
            redirectAttributes.addFlashAttribute("successMessage", "Cập nhật phòng thành công!");
        } catch (RuntimeException e) {
            if (addRoomBusinessFieldError(bindingResult, e)) {
                prepareRoomList(null, model);
                model.addAttribute("formAction", "/staff/phong/edit/" + id);
                model.addAttribute("openPhongModal", true);
                return "staff/phong";
            }
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/staff/phong";
    }

    @PostMapping("/staff/phong/delete/{id}")
    public String deleteRoom(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            phongService.deletePhong(id);
            redirectAttributes.addFlashAttribute("successMessage", "Đã xóa phòng thành công!");
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        return "redirect:/staff/phong";
    }

    private void prepareRoomList(String soPhong, Model model) {
        List<PhongResponseDTO> rooms = phongService.searchPhong(soPhong);
        model.addAttribute("soPhong", soPhong == null ? "" : soPhong);
        model.addAttribute("phongList", rooms);
        model.addAttribute("dsLoaiPhong", loaiPhongService.getAllLoaiPhong());
    }

    private boolean addRoomBusinessFieldError(BindingResult bindingResult, RuntimeException exception) {
        String message = exception.getMessage();
        if (message == null) {
            return false;
        }
        String normalizedMessage = message.toLowerCase(Locale.ROOT);
        if (normalizedMessage.contains("phòng")) {
            bindingResult.rejectValue("soPhong", "duplicate", message);
            return true;
        }
        if (normalizedMessage.contains("loại phòng")) {
            bindingResult.rejectValue("maLoaiPhong", "invalid", message);
            return true;
        }
        return false;
    }

    @GetMapping("/staff/dich-vu")
    public String services(@RequestParam(required = false) String tenDv, Model model) {
        model.addAttribute("tenDv", tenDv == null ? "" : tenDv);
        model.addAttribute("dichVuList", dichVuService.search(tenDv));
        return "staff/dich-vu";
    }

    @GetMapping("/staff/khach-hang")
    public String customers(@RequestParam(required = false) String hoTen,
                            @RequestParam(required = false) String email,
                            @RequestParam(required = false) String soDienThoai,
                            @RequestParam(required = false) String cccd,
                            @RequestParam(required = false) String soDonOrder,
                            Model model) {
        model.addAttribute("hoTen", hoTen == null ? "" : hoTen);
        model.addAttribute("email", email == null ? "" : email);
        model.addAttribute("soDienThoai", soDienThoai == null ? "" : soDienThoai);
        model.addAttribute("cccd", cccd == null ? "" : cccd);
        model.addAttribute("soDonOrder", soDonOrder == null ? "" : soDonOrder);
        model.addAttribute("khachHangList",
                khachHangService.searchAdvanced(hoTen, email, soDienThoai, cccd, soDonOrder));
        return "staff/khach-hang";
    }

}
