package com.college.complaintportal.controller;

import com.college.complaintportal.model.Complaint;
import com.college.complaintportal.model.ComplaintStatus;
import com.college.complaintportal.model.User;
import com.college.complaintportal.service.AuthService;
import com.college.complaintportal.service.ComplaintService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class AdminController {
    private final ComplaintService complaintService;
    private final AuthService authService;

    public AdminController(ComplaintService complaintService, AuthService authService) {
        this.complaintService = complaintService;
        this.authService = authService;
    }

    @GetMapping("/admin/complaints")
    public String adminList(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !authService.isAdmin(user)) {
            return "redirect:/login";
        }
        model.addAttribute("complaints", complaintService.listAll());
        model.addAttribute("statuses", ComplaintStatus.values());
        return "admin-complaints";
    }

    @GetMapping("/admin/complaints/{id}")
    public String detail(@PathVariable Long id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !authService.isAdmin(user)) {
            return "redirect:/login";
        }
        Complaint c = complaintService.findById(id);
        if (c == null) {
            return "redirect:/admin/complaints";
        }
        model.addAttribute("complaint", c);
        model.addAttribute("statuses", ComplaintStatus.values());
        return "admin-complaint-detail";
    }

    @PostMapping("/admin/complaints/status")
    public String updateStatus(@RequestParam Long id, @RequestParam ComplaintStatus status, @RequestParam(required = false) String adminMessage, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !authService.isAdmin(user)) {
            return "redirect:/login";
        }
        // naive update: find and set status
        for (Complaint c : complaintService.listAll()) {
            if (c.getId().equals(id)) {
                c.setStatus(status);
                if (adminMessage != null) {
                    c.setAdminMessage(adminMessage);
                }
                break;
            }
        }
        return "redirect:/admin/complaints";
    }
}


