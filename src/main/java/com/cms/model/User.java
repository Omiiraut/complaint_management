package com.cms.model;

import java.sql.Timestamp;

public class User {
    private int id;
    private String name, email, passwordHash, role, departmentName, className;
    private int departmentId;
    private boolean active;
    private Timestamp createdAt;

    public int getId() { return id; } public void setId(int v) { id = v; }
    public String getName() { return name; } public void setName(String v) { name = v; }
    public String getEmail() { return email; } public void setEmail(String v) { email = v; }
    public String getPasswordHash() { return passwordHash; } public void setPasswordHash(String v) { passwordHash = v; }
    public String getRole() { return role; } public void setRole(String v) { role = v; }
    public int getDepartmentId() { return departmentId; } public void setDepartmentId(int v) { departmentId = v; }
    public String getDepartmentName() { return departmentName; } public void setDepartmentName(String v) { departmentName = v; }
    public String getClassName() { return className; } public void setClassName(String v) { className = v; }
    public boolean isActive() { return active; } public void setActive(boolean v) { active = v; }
    public Timestamp getCreatedAt() { return createdAt; } public void setCreatedAt(Timestamp v) { createdAt = v; }

    public boolean isAdmin()   { return "ADMIN".equals(role); }
    public boolean isStaff()   { return "STAFF".equals(role); }
    public boolean isStudent() { return "STUDENT".equals(role); }
}