package com.college.complaintportal.controller;

import com.college.complaintportal.model.User;
import com.college.complaintportal.service.AuthService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class RootController {
    private final AuthService authService;

    public RootController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/")
    public String root(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "welcome";
        }
        if (authService.isAdmin(user)) {
            return "redirect:/admin/dashboard";
        }
        return "redirect:/student/dashboard";
    }
}


