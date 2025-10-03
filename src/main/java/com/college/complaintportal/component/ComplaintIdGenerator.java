package com.college.complaintportal.component;

import org.springframework.stereotype.Component;

import java.util.concurrent.atomic.AtomicLong;

@Component
public class ComplaintIdGenerator {
    private final AtomicLong sequence = new AtomicLong(1);

    public long nextId() {
        return sequence.getAndIncrement();
    }
}


