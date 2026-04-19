<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  User u=(User)session.getAttribute("user");
    Map<String,Integer> counts=(Map<String,Integer>)request.getAttribute("counts");
    List<Complaint> recent=(List<Complaint>)request.getAttribute("recent");
    if(counts==null)counts=new HashMap<>();
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Staff Dashboard — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Staff Dashboard</span>
    </header>
    <div class="page">
      <div class="page-hdr fade-in">
        <h1>Hello, <%=u.getName()%> 👋</h1>
        <p><%=u.getDepartmentName()%> · Your assigned complaint overview.</p>
      </div>

      <div class="stats">
        <div class="stat"><div class="stat-ic ic-total">📊</div><div><div class="stat-n"><%=counts.getOrDefault("TOTAL",0)%></div><div class="stat-l">Total Assigned</div></div></div>
        <div class="stat"><div class="stat-ic ic-assigned">📌</div><div><div class="stat-n"><%=counts.getOrDefault("ASSIGNED",0)%></div><div class="stat-l">New</div></div></div>
        <div class="stat"><div class="stat-ic ic-progress">🔧</div><div><div class="stat-n"><%=counts.getOrDefault("IN_PROGRESS",0)%></div><div class="stat-l">In Progress</div></div></div>
        <div class="stat"><div class="stat-ic ic-resolved">✅</div><div><div class="stat-n"><%=counts.getOrDefault("RESOLVED",0)%></div><div class="stat-l">Resolved</div></div></div>
      </div>

      <div class="card fade-in">
        <div class="card-hdr">
          <h2>Assigned Complaints</h2>
          <a href="<%=ctx%>/staff/complaints" class="btn btn-outline btn-sm">View All</a>
        </div>
        <div class="tbl-wrap">
          <%if(recent==null||recent.isEmpty()){%>
          <div class="empty"><div class="ei">🎉</div><h3>No complaints assigned</h3><p>You're all caught up!</p></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Student</th><th>Subject</th><th>Priority</th><th>Status</th><th>Assigned</th><th></th></tr></thead>
            <tbody>
            <%for(Complaint c:recent){%>
            <tr>
              <td><strong>#<%=c.getId()%></strong></td>
              <td>
                <div style="font-weight:500;font-size:.855rem"><%=c.getStudentName()%></div>
                <div class="text-sm text-muted"><%=c.getDepartment()%></div>
              </td>
              <td class="truncate" style="max-width:180px"><%=c.getSubject()%></td>
              <td><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td>
              <td><span class="badge <%=c.statusBadge()%>"><%=c.getStatus().replace("_"," ")%></span></td>
              <td class="text-sm text-muted"><%=c.getAssignedAt()!=null?c.getAssignedAt().toString().substring(0,10):""%></td>
              <td><a href="<%=ctx%>/staff/view-complaint?id=<%=c.getId()%>" class="btn btn-primary btn-sm">Handle</a></td>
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
