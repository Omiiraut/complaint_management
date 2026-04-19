package com.cms.servlet;

import com.cms.dao.ComplaintDAO;
import com.cms.dao.UserDAO;
import com.cms.model.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {
    "/login", "/logout", "/register",
    "/student/dashboard", "/student/complaints",
    "/student/new-complaint", "/student/view-complaint",
    "/staff/dashboard", "/staff/complaints",
    "/staff/view-complaint", "/staff/update-complaint",
    "/admin/dashboard", "/admin/complaints",
    "/admin/view-complaint", "/admin/assign",
    "/admin/staff", "/admin/add-staff", "/admin/toggle-staff",
    "/admin/report"
})
public class MainServlet extends HttpServlet {

    private UserDAO      userDAO;
    private ComplaintDAO complaintDAO;

    @Override
    public void init() throws ServletException {
        userDAO      = new UserDAO();
        complaintDAO = new ComplaintDAO();
    }

    // ===================== GET =====================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String path = req.getServletPath();
        String ctx  = req.getContextPath();

        try {
            if ("/login".equals(path)) {
                fwd(req, res, "/login.jsp");

            } else if ("/logout".equals(path)) {
                HttpSession s = req.getSession(false);
                if (s != null) s.invalidate();
                res.sendRedirect(ctx + "/login");

            } else if ("/register".equals(path)) {
                try {
                    req.setAttribute("depts", userDAO.getDepartments());
                } catch (Exception e) {
                    req.setAttribute("depts", new ArrayList<Department>());
                    req.setAttribute("error",
                        "Cannot load departments. Check: " +
                        "1) mysql-connector-j.jar is in WebContent/WEB-INF/lib/  " +
                        "2) DBConnection.java has correct USER/PASS  " +
                        "3) cms_schema.sql was imported  " +
                        "4) MySQL is running. Error: " + e.getMessage());
                }
                fwd(req, res, "/register.jsp");

            } else if ("/student/dashboard".equals(path)) {
                User u = getUser(req);
                req.setAttribute("counts", complaintDAO.counts(u.getId(), null));
                List<Complaint> all = complaintDAO.byStudent(u.getId());
                req.setAttribute("recent", all.subList(0, Math.min(5, all.size())));
                fwd(req, res, "/student_dashboard.jsp");

            } else if ("/student/complaints".equals(path)) {
                req.setAttribute("list", complaintDAO.byStudent(getUser(req).getId()));
                fwd(req, res, "/student_complaints.jsp");

            } else if ("/student/new-complaint".equals(path)) {
                req.setAttribute("categories", complaintDAO.getCategoriesMap());
                fwd(req, res, "/student_newcomplaint.jsp");

            } else if ("/student/view-complaint".equals(path)) {
                int id = intParam(req, "id");
                req.setAttribute("c",    complaintDAO.byId(id));
                req.setAttribute("logs", complaintDAO.logs(id));
                fwd(req, res, "/student_viewcomplaint.jsp");

            } else if ("/staff/dashboard".equals(path)) {
                User u = getUser(req);
                req.setAttribute("counts", complaintDAO.counts(null, u.getId()));
                req.setAttribute("recent", complaintDAO.byStaff(u.getId()));
                fwd(req, res, "/staff_dashboard.jsp");

            } else if ("/staff/complaints".equals(path)) {
                req.setAttribute("list", complaintDAO.byStaff(getUser(req).getId()));
                fwd(req, res, "/staff_complaints.jsp");

            } else if ("/staff/view-complaint".equals(path)) {
                int id = intParam(req, "id");
                req.setAttribute("c",    complaintDAO.byId(id));
                req.setAttribute("logs", complaintDAO.logs(id));
                fwd(req, res, "/staff_viewcomplaint.jsp");

            } else if ("/admin/dashboard".equals(path)) {
                req.setAttribute("counts", complaintDAO.counts(null, null));
                List<Complaint> pend = complaintDAO.all("PENDING", null);
                req.setAttribute("pending", pend.subList(0, Math.min(8, pend.size())));
                fwd(req, res, "/admin_dashboard.jsp");

            } else if ("/admin/complaints".equals(path)) {
                req.setAttribute("list",   complaintDAO.all(req.getParameter("status"), req.getParameter("deptId")));
                req.setAttribute("depts",  userDAO.getDepartments());
                req.setAttribute("counts", complaintDAO.counts(null, null));
                fwd(req, res, "/admin_complaints.jsp");

            } else if ("/admin/view-complaint".equals(path)) {
                int id = intParam(req, "id");
                req.setAttribute("c",     complaintDAO.byId(id));
                req.setAttribute("staff", userDAO.getStaff(null));
                req.setAttribute("logs",  complaintDAO.logs(id));
                fwd(req, res, "/admin_viewcomplaint.jsp");

            } else if ("/admin/staff".equals(path)) {
                String deptId = req.getParameter("deptId");
                Integer did = (deptId != null && !deptId.isEmpty()) ? Integer.parseInt(deptId) : null;
                req.setAttribute("list",  userDAO.getStaff(did));
                req.setAttribute("depts", userDAO.getDepartments());
                fwd(req, res, "/admin_staff.jsp");

            } else if ("/admin/add-staff".equals(path)) {
                req.setAttribute("depts", userDAO.getDepartments());
                fwd(req, res, "/admin_addstaff.jsp");

            } else if ("/admin/report".equals(path)) {
                req.setAttribute("data",   complaintDAO.report(
                    req.getParameter("from"), req.getParameter("to"),
                    req.getParameter("status"), req.getParameter("deptId")));
                req.setAttribute("depts",  userDAO.getDepartments());
                req.setAttribute("counts", complaintDAO.counts(null, null));
                fwd(req, res, "/admin_report.jsp");

            } else {
                res.sendRedirect(ctx + "/login");
            }

        } catch (Exception e) {
            showError(req, res, path, e);
        }
    }

    // ===================== POST =====================
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();
        String ctx  = req.getContextPath();

        try {
            if ("/login".equals(path)) {
                String email = req.getParameter("email");
                String pass  = req.getParameter("password");
                User u;
                try {
                    u = userDAO.login(email, pass);
                } catch (Exception e) {
                    req.setAttribute("error", "Database error: " + e.getMessage());
                    fwd(req, res, "/login.jsp");
                    return;
                }
                if (u == null) {
                    req.setAttribute("error", "Invalid email or password.");
                    fwd(req, res, "/login.jsp");
                    return;
                }
                req.getSession(true).setAttribute("user", u);
                if      (u.isAdmin()) res.sendRedirect(ctx + "/admin/dashboard");
                else if (u.isStaff()) res.sendRedirect(ctx + "/staff/dashboard");
                else                  res.sendRedirect(ctx + "/student/dashboard");

            } else if ("/register".equals(path)) {
                String name   = req.getParameter("name");
                String email  = req.getParameter("email");
                String pass   = req.getParameter("pass");
                String deptId = req.getParameter("deptId");
                String cls    = req.getParameter("cls");

                if (isBlank(name) || isBlank(email) || isBlank(pass) || isBlank(deptId)) {
                    req.setAttribute("error", "All required fields must be filled.");
                    req.setAttribute("depts", userDAO.getDepartments());
                    fwd(req, res, "/register.jsp");
                    return;
                }
                if (pass.length() < 6) {
                    req.setAttribute("error", "Password must be at least 6 characters.");
                    req.setAttribute("depts", userDAO.getDepartments());
                    fwd(req, res, "/register.jsp");
                    return;
                }
                if (userDAO.emailExists(email)) {
                    req.setAttribute("error", "Email already registered. Please login.");
                    req.setAttribute("depts", userDAO.getDepartments());
                    fwd(req, res, "/register.jsp");
                    return;
                }
                userDAO.registerStudent(name, email, pass,
                    Integer.parseInt(deptId), cls != null ? cls : "");
                req.setAttribute("success", "Registration successful! Please login.");
                fwd(req, res, "/login.jsp");

            } else if ("/student/new-complaint".equals(path)) {
                User u = getUser(req);
                String catId    = req.getParameter("catId");
                String subject  = req.getParameter("subject");
                String desc     = req.getParameter("desc");
                String priority = req.getParameter("priority");
                if (isBlank(subject) || isBlank(desc) || isBlank(catId)) {
                    req.setAttribute("error", "All fields are required.");
                    req.setAttribute("categories", complaintDAO.getCategoriesMap());
                    fwd(req, res, "/student_newcomplaint.jsp");
                    return;
                }
                int id = complaintDAO.file(u.getId(),
                    Integer.parseInt(catId), subject, desc, priority);
                res.sendRedirect(ctx + "/student/view-complaint?id=" + id + "&ok=1");

            } else if ("/staff/update-complaint".equals(path)) {
                User u = getUser(req);
                int cid = intParam(req, "cid");
                complaintDAO.updateStatus(cid,
                    req.getParameter("status"), u.getId(), req.getParameter("note"));
                res.sendRedirect(ctx + "/staff/view-complaint?id=" + cid + "&ok=1");

            } else if ("/admin/assign".equals(path)) {
                User u = getUser(req);
                int cid = intParam(req, "cid");
                complaintDAO.assign(cid, intParam(req, "staffId"), u.getId());
                res.sendRedirect(ctx + "/admin/view-complaint?id=" + cid + "&ok=assigned");

            } else if ("/admin/add-staff".equals(path)) {
                String name   = req.getParameter("name");
                String email  = req.getParameter("email");
                String pass   = req.getParameter("pass");
                String deptId = req.getParameter("deptId");
                if (userDAO.emailExists(email)) {
                    req.setAttribute("error", "Email already in use.");
                    req.setAttribute("depts", userDAO.getDepartments());
                    fwd(req, res, "/admin_addstaff.jsp");
                    return;
                }
                userDAO.addStaff(name, email, pass, Integer.parseInt(deptId));
                res.sendRedirect(ctx + "/admin/staff?ok=added");

            } else if ("/admin/toggle-staff".equals(path)) {
                userDAO.toggleStaff(intParam(req, "uid"),
                    "activate".equals(req.getParameter("action")));
                res.sendRedirect(ctx + "/admin/staff?ok=updated");

            } else {
                res.sendRedirect(ctx + "/login");
            }

        } catch (Exception e) {
            showError(req, res, path, e);
        }
    }

    // ===================== Helpers =====================
    private void fwd(HttpServletRequest req, HttpServletResponse res, String jsp)
            throws ServletException, IOException {
        req.getRequestDispatcher(jsp).forward(req, res);
    }

    private User getUser(HttpServletRequest req) {
        return (User) req.getSession().getAttribute("user");
    }

    private int intParam(HttpServletRequest req, String name) {
        String v = req.getParameter(name);
        if (v == null || v.trim().isEmpty())
            throw new NumberFormatException("Missing param: " + name);
        return Integer.parseInt(v.trim());
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private void showError(HttpServletRequest req, HttpServletResponse res,
                           String path, Exception e) throws IOException {
        res.setContentType("text/html;charset=UTF-8");
        res.setStatus(500);
        PrintWriter out = res.getWriter();
        out.println("<!DOCTYPE html><html><head><title>Error</title>");
        out.println("<style>body{font-family:Arial,sans-serif;padding:40px;background:#fff8f8}");
        out.println("h1{color:#dc2626}pre{background:#f1f5f9;padding:16px;border-radius:8px;");
        out.println("overflow:auto;font-size:12px}a{color:#1d4ed8}</style></head><body>");
        out.println("<h1>&#9888; Error on: " + path + "</h1>");
        out.println("<p><b>Type:</b> " + e.getClass().getName() + "</p>");
        out.println("<p><b>Message:</b> " + e.getMessage() + "</p>");
        out.println("<h3>Check these:</h3><ul>");
        out.println("<li>mysql-connector-j.jar inside <b>WebContent/WEB-INF/lib/</b></li>");
        out.println("<li>DBConnection.java: correct USER and PASS for your MySQL</li>");
        out.println("<li>cms_schema.sql was run in MySQL Workbench</li>");
        out.println("<li>MySQL service is running</li></ul>");
        out.println("<pre>");
        java.io.StringWriter sw = new java.io.StringWriter();
        e.printStackTrace(new java.io.PrintWriter(sw));
        out.println(sw.toString().replace("&","&amp;").replace("<","&lt;").replace(">","&gt;"));
        out.println("</pre>");
        out.println("<a href='" + req.getContextPath() + "/login'>&#8592; Back to Login</a>");
        out.println("</body></html>");
    }
}