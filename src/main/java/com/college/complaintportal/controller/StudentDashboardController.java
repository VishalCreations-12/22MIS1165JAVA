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

import java.util.EnumMap;
import java.util.List;
import java.util.Map;

@Controller
public class StudentDashboardController {
    private final ComplaintService complaintService;
    private final AuthService authService;

    public StudentDashboardController(ComplaintService complaintService, AuthService authService) {
        this.complaintService = complaintService;
        this.authService = authService;
    }

    @GetMapping("/student/dashboard")
    public String dashboard(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || authService.isAdmin(user)) {
            return "redirect:/login";
        }
        List<Complaint> all = complaintService.listAll();
        Map<ComplaintStatus, Integer> counts = new EnumMap<>(ComplaintStatus.class);
        for (ComplaintStatus s : ComplaintStatus.values()) counts.put(s, 0);
        for (Complaint c : all) {
            if (user.getUsername().equals(c.getCreatedBy())) {
                counts.put(c.getStatus(), counts.get(c.getStatus()) + 1);
            }
        }
        int openCount = counts.getOrDefault(ComplaintStatus.OPEN, 0);
        int inProgressCount = counts.getOrDefault(ComplaintStatus.IN_PROGRESS, 0);
        int resolvedCount = counts.getOrDefault(ComplaintStatus.RESOLVED, 0);
        model.addAttribute("openCount", openCount);
        model.addAttribute("inProgressCount", inProgressCount);
        model.addAttribute("resolvedCount", resolvedCount);
        // category counts for this student
        java.util.Map<String, Integer> categoryCounts = new java.util.HashMap<>();
        for (Complaint c : all) {
            if (user.getUsername().equals(c.getCreatedBy())) {
                String cat = c.getCategory();
                categoryCounts.put(cat, categoryCounts.getOrDefault(cat, 0) + 1);
            }
        }
        model.addAttribute("categoryCounts", categoryCounts);
        return "student-dashboard";
    }
}


