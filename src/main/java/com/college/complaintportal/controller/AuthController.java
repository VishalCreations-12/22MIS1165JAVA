package com.college.complaintportal.controller;

import com.college.complaintportal.model.User;
import com.college.complaintportal.service.AuthService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AuthController {
    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/login")
    public String loginForm() {
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String username, @RequestParam String password, HttpSession session, Model model) {
        User user = authService.login(username, password);
        if (user == null) {
            model.addAttribute("error", "Invalid credentials");
            return "login";
        }
        session.setAttribute("user", user);
        if (authService.isAdmin(user)) {
            return "redirect:/admin/dashboard";
        }
        return "redirect:/student/dashboard";
    }

    @GetMapping("/signup")
    public String signupForm(Model model) {
        model.addAttribute("user", new User());
        return "signup";
    }

    @PostMapping("/signup")
    public String signup(@ModelAttribute("user") User user, Model model, HttpSession session) {
        User created = authService.signup(user.getUsername(), user.getPassword());
        if (created == null) {
            model.addAttribute("error", "Username already exists");
            return "signup";
        }
        // auto-login after signup and redirect to student dashboard
        session.setAttribute("user", created);
        return "redirect:/student/dashboard";
    }

    @PostMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}


