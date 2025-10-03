package com.college.complaintportal.service;

import com.college.complaintportal.component.UserIdGenerator;
import com.college.complaintportal.model.Role;
import com.college.complaintportal.model.User;
import org.springframework.stereotype.Service;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class InMemoryAuthService implements AuthService {
    private final UserIdGenerator idGenerator;
    private final Map<String, User> usersByUsername = new ConcurrentHashMap<>();

    public InMemoryAuthService(UserIdGenerator idGenerator) {
        this.idGenerator = idGenerator;
        // bootstrap admin user
        User admin = new User();
        admin.setId(idGenerator.nextId());
        admin.setUsername("admin");
        admin.setPassword("admin");
        admin.setRole(Role.ADMIN);
        usersByUsername.put(admin.getUsername().toLowerCase(), admin);
    }

    @Override
    public User signup(String username, String password) {
        String key = username.toLowerCase();
        if (usersByUsername.containsKey(key)) {
            return null;
        }
        User user = new User();
        user.setId(idGenerator.nextId());
        user.setUsername(username);
        user.setPassword(password);
        user.setRole(Role.USER);
        usersByUsername.put(key, user);
        return user;
    }

    @Override
    public User login(String username, String password) {
        User user = usersByUsername.get(username.toLowerCase());
        if (user != null && user.getPassword().equals(password)) {
            return user;
        }
        return null;
    }

    @Override
    public User findByUsername(String username) {
        return usersByUsername.get(username.toLowerCase());
    }

    @Override
    public boolean isAdmin(User user) {
        return user != null && user.getRole() == Role.ADMIN;
    }
}


