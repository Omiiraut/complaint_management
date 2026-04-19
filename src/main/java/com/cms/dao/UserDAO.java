package com.cms.dao;

import com.cms.model.Department;
import com.cms.model.User;
import com.cms.util.DBConnection;
import com.cms.util.PasswordUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private User mapUser(ResultSet r) throws SQLException {
        User u = new User();
        u.setId(r.getInt("id"));
        u.setName(r.getString("name"));
        u.setEmail(r.getString("email"));
        u.setPasswordHash(r.getString("password_hash"));
        u.setRole(r.getString("role"));
        u.setDepartmentId(r.getInt("department_id"));
        u.setClassName(r.getString("class_name"));
        u.setActive(r.getInt("is_active") == 1);
        u.setCreatedAt(r.getTimestamp("created_at"));
        try { u.setDepartmentName(r.getString("dept_name")); } catch (SQLException ignored) {}
        return u;
    }

    public User login(String email, String plain) throws SQLException {
        String sql = "SELECT u.*, d.name dept_name FROM users u "
                   + "LEFT JOIN departments d ON u.department_id=d.id "
                   + "WHERE u.email=? AND u.is_active=1";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email.trim().toLowerCase());
            ResultSet r = ps.executeQuery();
            if (r.next() && PasswordUtil.verify(plain, r.getString("password_hash"))) {
                return mapUser(r);
            }
        }
        return null;
    }

    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT 1 FROM users WHERE email=?";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email.trim().toLowerCase());
            return ps.executeQuery().next();
        }
    }

    public int registerStudent(String name, String email, String plain,
                               int deptId, String cls) throws SQLException {
        String sql = "INSERT INTO users(name,email,password_hash,role,department_id,class_name)"
                   + " VALUES(?,?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, name.trim());
            ps.setString(2, email.trim().toLowerCase());
            ps.setString(3, PasswordUtil.hash(plain));
            ps.setString(4, "STUDENT");
            ps.setInt(5, deptId);
            ps.setString(6, cls);
            ps.executeUpdate();
            ResultSet rk = ps.getGeneratedKeys();
            return rk.next() ? rk.getInt(1) : -1;
        }
    }

    public int addStaff(String name, String email, String plain, int deptId) throws SQLException {
        String sql = "INSERT INTO users(name,email,password_hash,role,department_id)"
                   + " VALUES(?,?,?,?,?)";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, name.trim());
            ps.setString(2, email.trim().toLowerCase());
            ps.setString(3, PasswordUtil.hash(plain));
            ps.setString(4, "STAFF");
            ps.setInt(5, deptId);
            ps.executeUpdate();
            ResultSet rk = ps.getGeneratedKeys();
            return rk.next() ? rk.getInt(1) : -1;
        }
    }

    public void toggleStaff(int id, boolean activate) throws SQLException {
        String sql = "UPDATE users SET is_active=? WHERE id=? AND role='STAFF'";
        try (Connection c = DBConnection.get();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, activate ? 1 : 0);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    public List<User> getStaff(Integer deptId) throws SQLException {
        String sql = "SELECT u.*, d.name dept_name FROM users u "
                   + "LEFT JOIN departments d ON u.department_id=d.id "
                   + "WHERE u.role='STAFF'"
                   + (deptId != null ? " AND u.department_id=" + deptId : "")
                   + " ORDER BY u.name";
        List<User> list = new ArrayList<User>();
        try (Connection c = DBConnection.get();
             Statement st = c.createStatement();
             ResultSet r = st.executeQuery(sql)) {
            while (r.next()) list.add(mapUser(r));
        }
        return list;
    }

    public List<Department> getDepartments() throws SQLException {
        String sql = "SELECT * FROM departments ORDER BY name";
        List<Department> list = new ArrayList<Department>();
        try (Connection c = DBConnection.get();
             Statement st = c.createStatement();
             ResultSet r = st.executeQuery(sql)) {
            while (r.next()) {
                Department d = new Department();
                d.setId(r.getInt("id"));
                d.setName(r.getString("name"));
                d.setCode(r.getString("code"));
                list.add(d);
            }
        }
        return list;
    }
}