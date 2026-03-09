package com.skillswap.models;

import java.sql.Date;

public class GroupSession {
    private int id;
    private int hostId;
    private String title;
    private String description;
    private Date sessionDate;
    private String meetLink;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getHostId() { return hostId; }
    public void setHostId(int hostId) { this.hostId = hostId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Date getSessionDate() { return sessionDate; }
    public void setSessionDate(Date sessionDate) { this.sessionDate = sessionDate; }

    public String getMeetLink() { return meetLink; }
    public void setMeetLink(String meetLink) { this.meetLink = meetLink; }
}
