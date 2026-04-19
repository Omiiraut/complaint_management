<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  User u=(User)session.getAttribute("user");
    Map<String,Integer> counts=(Map<String,Integer>)request.getAttribute("counts");
    List<Complaint> recent=(List<Complaint>)request.getAttribute("recent");
    if(counts==null)counts=new HashMap<>();
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Dashboard — Student</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Dashboard</span>
      <a href="<%=ctx%>/student/new-complaint" class="btn btn-accent btn-sm">+ New Complaint</a>
    </header>
    <div class="page">
      <div class="page-hdr fade-in">
        <h1>Hello, <%=u.getName()%> 👋</h1>
        <p>Here's your complaint overview.</p>
      </div>

      <div class="stats">
        <div class="stat"><div class="stat-ic ic-total">📊</div><div><div class="stat-n"><%=counts.getOrDefault("TOTAL",0)%></div><div class="stat-l">Total Filed</div></div></div>
        <div class="stat"><div class="stat-ic ic-pending">⏳</div><div><div class="stat-n"><%=counts.getOrDefault("PENDING",0)%></div><div class="stat-l">Pending</div></div></div>
        <div class="stat"><div class="stat-ic ic-assigned">📌</div><div><div class="stat-n"><%=counts.getOrDefault("ASSIGNED",0)+counts.getOrDefault("IN_PROGRESS",0)%></div><div class="stat-l">In Progress</div></div></div>
        <div class="stat"><div class="stat-ic ic-resolved">✅</div><div><div class="stat-n"><%=counts.getOrDefault("RESOLVED",0)%></div><div class="stat-l">Resolved</div></div></div>
      </div>

      <div class="card fade-in">
        <div class="card-hdr">
          <h2>Recent Complaints</h2>
          <a href="<%=ctx%>/student/complaints" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="tbl-wrap">
          <%if(recent==null||recent.isEmpty()){%>
          <div class="empty"><div class="ei">📭</div><h3>No complaints yet</h3><p>File your first complaint to get started.</p>
            <a href="<%=ctx%>/student/new-complaint" class="btn btn-primary" style="margin-top:14px">File Complaint</a></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Subject</th><th>Category</th><th>Priority</th><th>Status</th><th>Filed</th><th></th></tr></thead>
            <tbody>
            <%for(Complaint c:recent){%>
            <tr>
              <td><strong>#<%=c.getId()%></strong></td>
              <td class="truncate" style="max-width:200px"><%=c.getSubject()%></td>
              <td><%=c.getCategoryName()%></td>
              <td><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td>
              <td><span class="badge <%=c.statusBadge()%>"><%=c.getStatus().replace("_"," ")%></span></td>
              <td class="text-sm text-muted"><%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%></td>
              <td><a href="<%=ctx%>/student/view-complaint?id=<%=c.getId()%>" class="btn btn-outline btn-sm">View</a></td>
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
