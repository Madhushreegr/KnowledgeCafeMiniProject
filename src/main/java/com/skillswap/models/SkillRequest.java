package com.skillswap.models;

import java.sql.Timestamp;

public class SkillRequest {
    private int id;
    private int fromUserId;
    private int toUserId;
    private String skillRequested;
    private String status;
    private Timestamp requestDate;

    public SkillRequest() {}

    public SkillRequest(int id, int fromUserId, int toUserId, String skillRequested, String status, Timestamp requestDate) {
        this.id = id;
        this.fromUserId = fromUserId;
        this.toUserId = toUserId;
        this.skillRequested = skillRequested;
        this.status = status;
        this.requestDate = requestDate;
    }

    // Getters and setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getFromUserId() { return fromUserId; }
    public void setFromUserId(int fromUserId) { this.fromUserId = fromUserId; }

    public int getToUserId() { return toUserId; }
    public void setToUserId(int toUserId) { this.toUserId = toUserId; }

    public String getSkillRequested() { return skillRequested; }
    public void setSkillRequested(String skillRequested) { this.skillRequested = skillRequested; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getRequestDate() { return requestDate; }
    public void setRequestDate(Timestamp requestDate) { this.requestDate = requestDate; }
}
