package com.cms.dao;

import com.cms.model.Complaint;
import com.cms.model.ComplaintLog;
import com.cms.util.DBConnection;

import java.sql.*;
import java.util.*;

public class ComplaintDAO {

    private static final String BASE =
        "SELECT c.*, u.name student_name, u.email student_email, u.class_name student_class, " +
        "d.name dept_name, cat.name cat_name, s.name staff_name " +
        "FROM complaints c " +
        "JOIN users u ON c.student_id=u.id " +
        "JOIN departments d ON u.department_id=d.id " +
        "JOIN categories cat ON c.category_id=cat.id " +
        "LEFT JOIN users s ON c.assigned_to=s.id ";

    private Complaint map(ResultSet r) throws SQLException {
        Complaint c = new Complaint();
        c.setId(r.getInt("id"));
        c.setStudentId(r.getInt("student_id"));
        c.setStudentName(r.getString("student_name"));
        c.setStudentEmail(r.getString("student_email"));
        c.setStudentClass(r.getString("student_class"));
        c.setDepartment(r.getString("dept_name"));
        c.setCategoryId(r.getInt("category_id"));
        c.setCategoryName(r.getString("cat_name"));
        c.setSubject(r.getString("subject"));
        c.setDescription(r.getString("description"));
        c.setStatus(r.getString("status"));
        c.setPriority(r.getString("priority"));
        c.setAssignedTo(r.getInt("assigned_to"));
        c.setAssignedToName(r.getString("staff_name"));
        c.setAssignedBy(r.getInt("assigned_by"));
        c.setResolutionNote(r.getString("resolution_note"));
        c.setCreatedAt(r.getTimestamp("created_at"));
        c.setUpdatedAt(r.getTimestamp("updated_at"));
        c.setAssignedAt(r.getTimestamp("assigned_at"));
        c.setResolvedAt(r.getTimestamp("resolved_at"));
        return c;
    }

    private void log(Connection con, int cid, int actorId, String action, String note) {
        try (PreparedStatement ps = con.prepareStatement(
                "INSERT INTO complaint_logs(complaint_id,actor_id,action,note) VALUES(?,?,?,?)")) {
            ps.setInt(1, cid); ps.setInt(2, actorId);
            ps.setString(3, action); ps.setString(4, note);
            ps.executeUpdate();
        } catch (SQLException ignored) {}
    }

    public int file(int studentId, int catId, String subject, String desc, String priority) throws SQLException {
        String sql = "INSERT INTO complaints(student_id,category_id,subject,description,status,priority) VALUES(?,?,?,?,?,?)";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, studentId); ps.setInt(2, catId);
            ps.setString(3, subject); ps.setString(4, desc);
            ps.setString(5, "PENDING"); ps.setString(6, priority);
            ps.executeUpdate();
            ResultSet rk = ps.getGeneratedKeys();
            if (rk.next()) {
                int id = rk.getInt(1);
                log(con, id, studentId, "FILED", "Complaint submitted.");
                return id;
            }
        }
        return -1;
    }

    public List<Complaint> byStudent(int studentId) throws SQLException {
        return query(BASE + "WHERE c.student_id=? ORDER BY c.created_at DESC", studentId);
    }

    public List<Complaint> byStaff(int staffId) throws SQLException {
        return query(BASE + "WHERE c.assigned_to=? ORDER BY c.updated_at DESC", staffId);
    }

    public List<Complaint> all(String status, String deptId) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE);
        List<Object> params = new ArrayList<>();
        List<String> where = new ArrayList<>();
        if (status != null && !status.isEmpty())  { where.add("c.status=?");         params.add(status); }
        if (deptId != null && !deptId.isEmpty())  { where.add("u.department_id=?");  params.add(Integer.parseInt(deptId)); }
        if (!where.isEmpty()) sql.append("WHERE ").append(String.join(" AND ", where));
        sql.append(" ORDER BY c.created_at DESC");
        List<Complaint> list = new ArrayList<>();
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                if (params.get(i) instanceof String) ps.setString(i+1, (String)params.get(i));
                else ps.setInt(i+1, (Integer)params.get(i));
            }
            ResultSet r = ps.executeQuery();
            while (r.next()) list.add(map(r));
        }
        return list;
    }

    public Complaint byId(int id) throws SQLException {
        List<Complaint> list = query(BASE + "WHERE c.id=?", id);
        return list.isEmpty() ? null : list.get(0);
    }

    public void assign(int cid, int staffId, int adminId) throws SQLException {
        try (Connection con = DBConnection.get();
             PreparedStatement ps = con.prepareStatement(
                "UPDATE complaints SET assigned_to=?,assigned_by=?,assigned_at=NOW(),status='ASSIGNED' WHERE id=?")) {
            ps.setInt(1, staffId); ps.setInt(2, adminId); ps.setInt(3, cid);
            ps.executeUpdate();
            log(con, cid, adminId, "ASSIGNED", "Assigned to staff ID " + staffId);
        }
    }

    public void updateStatus(int cid, String status, int actorId, String note) throws SQLException {
        String sql = "RESOLVED".equals(status)
            ? "UPDATE complaints SET status=?,resolution_note=?,resolved_at=NOW(),updated_at=NOW() WHERE id=?"
            : "UPDATE complaints SET status=?,updated_at=NOW() WHERE id=?";
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            if ("RESOLVED".equals(status)) { ps.setString(2, note); ps.setInt(3, cid); }
            else { ps.setInt(2, cid); }
            ps.executeUpdate();
            log(con, cid, actorId, "STATUS → " + status, note);
        }
    }

    public Map<String,Integer> counts(Integer studentId, Integer staffId) throws SQLException {
        StringBuilder sql = new StringBuilder("SELECT status, COUNT(*) n FROM complaints");
        if (studentId != null) sql.append(" WHERE student_id=").append(studentId);
        else if (staffId != null) sql.append(" WHERE assigned_to=").append(staffId);
        sql.append(" GROUP BY status");
        Map<String,Integer> m = new LinkedHashMap<>();
        int total = 0;
        try (Connection con = DBConnection.get(); ResultSet r = con.createStatement().executeQuery(sql.toString())) {
            while (r.next()) { int n = r.getInt("n"); m.put(r.getString("status"), n); total += n; }
        }
        m.put("TOTAL", total);
        return m;
    }

    public List<ComplaintLog> logs(int cid) throws SQLException {
        String sql = "SELECT l.*, u.name actor_name FROM complaint_logs l JOIN users u ON l.actor_id=u.id WHERE l.complaint_id=? ORDER BY l.created_at";
        List<ComplaintLog> list = new ArrayList<>();
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, cid); ResultSet r = ps.executeQuery();
            while (r.next()) {
                ComplaintLog l = new ComplaintLog();
                l.setId(r.getInt("id")); l.setComplaintId(cid);
                l.setActorId(r.getInt("actor_id")); l.setActorName(r.getString("actor_name"));
                l.setAction(r.getString("action")); l.setNote(r.getString("note"));
                l.setCreatedAt(r.getTimestamp("created_at"));
                list.add(l);
            }
        }
        return list;
    }

    public Map<String,String> getCategoriesMap() throws SQLException {
        Map<String,String> m = new LinkedHashMap<>();
        try (Connection con = DBConnection.get(); ResultSet r = con.createStatement().executeQuery("SELECT id,name FROM categories ORDER BY name")) {
            while (r.next()) m.put(r.getString("id"), r.getString("name"));
        }
        return m;
    }

    // report: all with date/status/dept filters
    public List<Complaint> report(String from, String to, String status, String deptId) throws SQLException {
        StringBuilder sql = new StringBuilder(BASE);
        List<Object> params = new ArrayList<>();
        List<String> where = new ArrayList<>();
        if (from   != null && !from.isEmpty())   { where.add("DATE(c.created_at)>=?"); params.add(from); }
        if (to     != null && !to.isEmpty())     { where.add("DATE(c.created_at)<=?"); params.add(to); }
        if (status != null && !status.isEmpty()) { where.add("c.status=?");            params.add(status); }
        if (deptId != null && !deptId.isEmpty()) { where.add("u.department_id=?");     params.add(Integer.parseInt(deptId)); }
        if (!where.isEmpty()) sql.append("WHERE ").append(String.join(" AND ", where));
        sql.append(" ORDER BY c.created_at DESC");
        List<Complaint> list = new ArrayList<>();
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                if (params.get(i) instanceof String) ps.setString(i+1, (String)params.get(i));
                else ps.setInt(i+1, (Integer)params.get(i));
            }
            ResultSet r = ps.executeQuery();
            while (r.next()) list.add(map(r));
        }
        return list;
    }

    private List<Complaint> query(String sql, int param) throws SQLException {
        List<Complaint> list = new ArrayList<>();
        try (Connection con = DBConnection.get(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, param); ResultSet r = ps.executeQuery();
            while (r.next()) list.add(map(r));
        }
        return list;
    }
}
