<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.User" %>
<%
    User _u    = (User) session.getAttribute("user");
    String _ctx  = request.getContextPath();
    String _role = (_u != null) ? _u.getRole() : "STUDENT";
    String _name = (_u != null) ? _u.getName() : "User";
    String _dept = (_u != null && _u.getDepartmentName() != null) ? _u.getDepartmentName() : "";
    String _av   = String.valueOf(_name.charAt(0)).toUpperCase();
%>
<div id="progress-bar"></div>
<div id="ajax-spinner"><span class="spin-ic"></span>Loading&#8230;</div>
<div id="sb-overlay"></div>

<aside class="sidebar" id="sidebar">
  <div class="sb-logo">
    <div class="icon">
      <% if ("ADMIN".equals(_role)) { %>&#9881;<% } else if ("STAFF".equals(_role)) { %>&#128295;<% } else { %>&#127891;<% } %>
    </div>
    <div>
      <div class="t1">CMS Portal</div>
      <div class="t2">
        <% if ("ADMIN".equals(_role)) { %>Admin Panel<% } else if ("STAFF".equals(_role)) { %>Staff Panel<% } else { %>Student Panel<% } %>
      </div>
    </div>
  </div>

  <nav class="sb-nav">
    <% if ("STUDENT".equals(_role)) { %>
      <div class="sb-sec">Menu</div>
      <a class="sb-link" href="<%=_ctx%>/student/dashboard">&#127968; Dashboard</a>
      <a class="sb-link" href="<%=_ctx%>/student/new-complaint">&#9998; New Complaint</a>
      <a class="sb-link" href="<%=_ctx%>/student/complaints">&#128203; My Complaints</a>
    <% } else if ("STAFF".equals(_role)) { %>
      <div class="sb-sec">Menu</div>
      <a class="sb-link" href="<%=_ctx%>/staff/dashboard">&#127968; Dashboard</a>
      <a class="sb-link" href="<%=_ctx%>/staff/complaints">&#128203; Assigned Complaints</a>
    <% } else { %>
      <div class="sb-sec">Overview</div>
      <a class="sb-link" href="<%=_ctx%>/admin/dashboard">&#127968; Dashboard</a>
      <div class="sb-sec">Complaints</div>
      <a class="sb-link" href="<%=_ctx%>/admin/complaints">&#128203; All Complaints</a>
      <a class="sb-link" href="<%=_ctx%>/admin/complaints?status=PENDING">&#9203; Pending</a>
      <div class="sb-sec">Management</div>
      <a class="sb-link" href="<%=_ctx%>/admin/staff">&#128101; Staff Members</a>
      <a class="sb-link" href="<%=_ctx%>/admin/add-staff">&#10133; Add Staff</a>
      <div class="sb-sec">Analytics</div>
      <a class="sb-link" href="<%=_ctx%>/admin/report">&#128202; Reports</a>
    <% } %>
  </nav>

  <div class="sb-foot">
    <div class="sb-user">
      <div class="sb-av"><%=_av%></div>
      <div>
        <div class="sb-un"><%=_name%></div>
        <div class="sb-ur"><%=_role%><% if (!_dept.isEmpty()) { %> &middot; <%=_dept%><% } %></div>
      </div>
    </div>
    <a href="<%=_ctx%>/logout" class="logout-btn"
       style="margin-top:10px;display:flex;align-items:center;gap:8px;
              color:rgba(255,255,255,.65);font-size:.8rem;text-decoration:none">
      &#128682; Sign Out
    </a>
  </div>
</aside>