package com.cms.model;

import java.sql.Timestamp;

public class ComplaintLog {
    private int id, complaintId, actorId;
    private String actorName, action, note;
    private Timestamp createdAt;

    public int getId() { return id; } public void setId(int v) { id = v; }
    public int getComplaintId() { return complaintId; } public void setComplaintId(int v) { complaintId = v; }
    public int getActorId() { return actorId; } public void setActorId(int v) { actorId = v; }
    public String getActorName() { return actorName; } public void setActorName(String v) { actorName = v; }
    public String getAction() { return action; } public void setAction(String v) { action = v; }
    public String getNote() { return note; } public void setNote(String v) { note = v; }
    public Timestamp getCreatedAt() { return createdAt; } public void setCreatedAt(Timestamp v) { createdAt = v; }
}