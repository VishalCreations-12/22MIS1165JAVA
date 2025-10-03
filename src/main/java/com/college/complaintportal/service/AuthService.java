package com.college.complaintportal.service;

import com.college.complaintportal.model.Role;
import com.college.complaintportal.model.User;

public interface AuthService {
    User signup(String username, String password);
    User login(String username, String password);
    User findByUsername(String username);
    boolean isAdmin(User user);
}


