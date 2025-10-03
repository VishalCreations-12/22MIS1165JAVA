package com.college.complaintportal.service;

import com.college.complaintportal.component.ComplaintIdGenerator;
import com.college.complaintportal.model.Complaint;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Service
public class InMemoryComplaintService implements ComplaintService {

    private final ComplaintIdGenerator idGenerator;
    private final List<Complaint> complaints = Collections.synchronizedList(new ArrayList<>());

    public InMemoryComplaintService(ComplaintIdGenerator idGenerator) {
        this.idGenerator = idGenerator;
    }

    @Override
    public Complaint submitComplaint(Complaint complaint) {
        complaint.setId(idGenerator.nextId());
        complaints.add(complaint);
        return complaint;
    }

    @Override
    public List<Complaint> listAll() {
        return new ArrayList<>(complaints);
    }

    @Override
    public Complaint findById(Long id) {
        for (Complaint c : complaints) {
            if (c.getId().equals(id)) return c;
        }
        return null;
    }
}



