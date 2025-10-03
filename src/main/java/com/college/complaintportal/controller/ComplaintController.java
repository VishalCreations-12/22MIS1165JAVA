package com.college.complaintportal.controller;

import com.college.complaintportal.model.Complaint;
import com.college.complaintportal.service.ComplaintService;
import jakarta.validation.Valid;
import jakarta.servlet.http.HttpSession;
import com.college.complaintportal.model.User;
import com.college.complaintportal.model.Role;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class ComplaintController {

    private final ComplaintService complaintService;

    @Autowired
    public ComplaintController(ComplaintService complaintService) {
        this.complaintService = complaintService;
    }

    @GetMapping({"/", "/complaints/new"})
    public String showForm(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/login";
        }
        if (user.getRole() == Role.ADMIN) {
            return "redirect:/admin/dashboard";
        }
        model.addAttribute("complaint", new Complaint());
        return "complaint-form";
    }

    @PostMapping("/complaints")
    public String submit(@Valid @ModelAttribute("complaint") Complaint complaint, BindingResult result, Model model, HttpSession session) {
        if (result.hasErrors()) {
            return "complaint-form";
        }
        User user = (User) session.getAttribute("user");
        if (user != null && user.getRole() != Role.ADMIN) {
            complaint.setCreatedBy(user.getUsername());
        } else if (user != null && user.getRole() == Role.ADMIN) {
            return "redirect:/admin/dashboard";
        }
        complaintService.submitComplaint(complaint);
        return "redirect:/complaints";
    }

    @GetMapping("/complaints")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("complaints", complaintService.listAll());
        return "complaint-list";
    }
}



