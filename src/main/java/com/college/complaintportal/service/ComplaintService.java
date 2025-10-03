package com.college.complaintportal.service;

import com.college.complaintportal.model.Complaint;

import java.util.List;

public interface ComplaintService {
    Complaint submitComplaint(Complaint complaint);
    List<Complaint> listAll();
    Complaint findById(Long id);
}



