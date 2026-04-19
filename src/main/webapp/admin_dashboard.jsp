<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  Map<String,Integer> counts=(Map<String,Integer>)request.getAttribute("counts");
    List<Complaint> pending=(List<Complaint>)request.getAttribute("pending");
    if(counts==null)counts=new HashMap<>();
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Dashboard — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Admin Dashboard</span>
      <div class="flex gap-1">
        <a href="<%=ctx%>/admin/report" class="btn btn-outline btn-sm">📊 Reports</a>
        <a href="<%=ctx%>/admin/add-staff" class="btn btn-accent btn-sm">+ Add Staff</a>
      </div>
    </header>
    <div class="page">
      <div class="page-hdr fade-in">
        <h1>System Overview</h1>
        <p>Manage all college complaints from one place.</p>
      </div>

      <div class="stats">
        <div class="stat"><div class="stat-ic ic-total">📊</div><div><div class="stat-n"><%=counts.getOrDefault("TOTAL",0)%></div><div class="stat-l">Total</div></div></div>
        <div class="stat"><div class="stat-ic ic-pending">⏳</div><div><div class="stat-n"><%=counts.getOrDefault("PENDING",0)%></div><div class="stat-l">Pending</div></div></div>
        <div class="stat"><div class="stat-ic ic-assigned">📌</div><div><div class="stat-n"><%=counts.getOrDefault("ASSIGNED",0)%></div><div class="stat-l">Assigned</div></div></div>
        <div class="stat"><div class="stat-ic ic-progress">🔧</div><div><div class="stat-n"><%=counts.getOrDefault("IN_PROGRESS",0)%></div><div class="stat-l">In Progress</div></div></div>
        <div class="stat"><div class="stat-ic ic-resolved">✅</div><div><div class="stat-n"><%=counts.getOrDefault("RESOLVED",0)%></div><div class="stat-l">Resolved</div></div></div>
        <div class="stat"><div class="stat-ic ic-rejected">❌</div><div><div class="stat-n"><%=counts.getOrDefault("REJECTED",0)%></div><div class="stat-l">Rejected</div></div></div>
      </div>

      <!-- Quick actions -->
      <div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(190px,1fr));gap:14px;margin-bottom:22px">
        <a href="<%=ctx%>/admin/complaints?status=PENDING" class="card" style="padding:16px;display:flex;align-items:center;gap:12px;text-decoration:none;transition:transform .18s" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''">
          <span style="font-size:1.6rem">⏳</span><div><div style="font-weight:600;font-size:.875rem">Review Pending</div><div class="text-sm text-muted">Assign unreviewed</div></div></a>
        <a href="<%=ctx%>/admin/staff" class="card" style="padding:16px;display:flex;align-items:center;gap:12px;text-decoration:none;transition:transform .18s" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''">
          <span style="font-size:1.6rem">👥</span><div><div style="font-weight:600;font-size:.875rem">Manage Staff</div><div class="text-sm text-muted">Add, view, toggle</div></div></a>
        <a href="<%=ctx%>/admin/report" class="card" style="padding:16px;display:flex;align-items:center;gap:12px;text-decoration:none;transition:transform .18s" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''">
          <span style="font-size:1.6rem">📊</span><div><div style="font-weight:600;font-size:.875rem">Generate Report</div><div class="text-sm text-muted">Export CSV / print</div></div></a>
        <a href="<%=ctx%>/admin/complaints" class="card" style="padding:16px;display:flex;align-items:center;gap:12px;text-decoration:none;transition:transform .18s" onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform=''">
          <span style="font-size:1.6rem">📋</span><div><div style="font-weight:600;font-size:.875rem">All Complaints</div><div class="text-sm text-muted">Filter by status/dept</div></div></a>
      </div>

      <!-- Pending table -->
      <div class="card fade-in">
        <div class="card-hdr">
          <h2>⏳ Needs Attention — Pending Complaints</h2>
          <a href="<%=ctx%>/admin/complaints?status=PENDING" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="tbl-wrap">
          <%if(pending==null||pending.isEmpty()){%>
          <div class="empty"><div class="ei">🎉</div><h3>All caught up!</h3><p>No pending complaints.</p></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Student</th><th>Dept</th><th>Subject</th><th>Priority</th><th>Filed</th><th></th></tr></thead>
            <tbody>
            <%for(Complaint c:pending){%>
            <tr>
              <td><strong>#<%=c.getId()%></strong></td>
              <td>
                <div style="font-weight:500;font-size:.855rem"><%=c.getStudentName()%></div>
                <div class="text-sm text-muted"><%=c.getStudentEmail()%></div>
              </td>
              <td class="text-sm"><%=c.getDepartment()%></td>
              <td class="truncate" style="max-width:180px"><%=c.getSubject()%></td>
              <td><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td>
              <td class="text-sm text-muted"><%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%></td>
              <td><a href="<%=ctx%>/admin/view-complaint?id=<%=c.getId()%>" class="btn btn-primary btn-sm">Assign →</a></td>
            </tr>
            <%}%>
            </tbody>
          </table>
          <%}%>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
</body></html>
