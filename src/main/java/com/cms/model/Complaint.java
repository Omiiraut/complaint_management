package com.cms.model;

import java.sql.Timestamp;

public class Complaint {
    private int id, studentId, categoryId, assignedTo, assignedBy;
    private String subject, description, status, priority;
    private String studentName, studentEmail, studentClass, department;
    private String categoryName, assignedToName;
    private String resolutionNote;
    private Timestamp createdAt, updatedAt, assignedAt, resolvedAt;

    public int getId() { return id; } public void setId(int v) { id = v; }
    public int getStudentId() { return studentId; } public void setStudentId(int v) { studentId = v; }
    public int getCategoryId() { return categoryId; } public void setCategoryId(int v) { categoryId = v; }
    public int getAssignedTo() { return assignedTo; } public void setAssignedTo(int v) { assignedTo = v; }
    public int getAssignedBy() { return assignedBy; } public void setAssignedBy(int v) { assignedBy = v; }
    public String getSubject() { return subject; } public void setSubject(String v) { subject = v; }
    public String getDescription() { return description; } public void setDescription(String v) { description = v; }
    public String getStatus() { return status; } public void setStatus(String v) { status = v; }
    public String getPriority() { return priority; } public void setPriority(String v) { priority = v; }
    public String getStudentName() { return studentName; } public void setStudentName(String v) { studentName = v; }
    public String getStudentEmail() { return studentEmail; } public void setStudentEmail(String v) { studentEmail = v; }
    public String getStudentClass() { return studentClass; } public void setStudentClass(String v) { studentClass = v; }
    public String getDepartment() { return department; } public void setDepartment(String v) { department = v; }
    public String getCategoryName() { return categoryName; } public void setCategoryName(String v) { categoryName = v; }
    public String getAssignedToName() { return assignedToName; } public void setAssignedToName(String v) { assignedToName = v; }
    public String getResolutionNote() { return resolutionNote; } public void setResolutionNote(String v) { resolutionNote = v; }
    public Timestamp getCreatedAt() { return createdAt; } public void setCreatedAt(Timestamp v) { createdAt = v; }
    public Timestamp getUpdatedAt() { return updatedAt; } public void setUpdatedAt(Timestamp v) { updatedAt = v; }
    public Timestamp getAssignedAt() { return assignedAt; } public void setAssignedAt(Timestamp v) { assignedAt = v; }
    public Timestamp getResolvedAt() { return resolvedAt; } public void setResolvedAt(Timestamp v) { resolvedAt = v; }

    public String statusBadge() {
        if (status == null) return "badge-grey";
        if ("PENDING".equals(status))     return "badge-yellow";
        if ("ASSIGNED".equals(status))    return "badge-blue";
        if ("IN_PROGRESS".equals(status)) return "badge-purple";
        if ("RESOLVED".equals(status))    return "badge-green";
        if ("REJECTED".equals(status))    return "badge-red";
        return "badge-grey";
    }

    public String priorityBadge() {
        if (priority == null) return "badge-grey";
        if ("LOW".equals(priority))    return "badge-green";
        if ("MEDIUM".equals(priority)) return "badge-blue";
        if ("HIGH".equals(priority))   return "badge-yellow";
        if ("URGENT".equals(priority)) return "badge-red";
        return "badge-grey";
    }
}