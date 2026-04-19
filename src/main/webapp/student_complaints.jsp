<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<Complaint> list=(List<Complaint>)request.getAttribute("list");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>My Complaints — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">My Complaints</span>
      <div class="flex gap-1">
        <input id="search" type="text" class="input" style="width:210px" placeholder="🔍 Search…">
        <a href="<%=ctx%>/student/new-complaint" class="btn btn-accent btn-sm">+ New</a>
      </div>
    </header>
    <div class="page">
      <div class="card fade-in">
        <div class="tbl-wrap">
          <%if(list==null||list.isEmpty()){%>
          <div class="empty"><div class="ei">📭</div><h3>No complaints yet</h3>
            <a href="<%=ctx%>/student/new-complaint" class="btn btn-primary" style="margin-top:14px">File First Complaint</a></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Subject</th><th>Category</th><th>Priority</th><th>Status</th><th>Assigned To</th><th>Filed</th><th>Updated</th><th></th></tr></thead>
            <tbody>
            <%for(Complaint c:list){%>
            <tr>
              <td><strong>#<%=c.getId()%></strong></td>
              <td class="truncate" style="max-width:190px"><strong><%=c.getSubject()%></strong></td>
              <td class="text-sm"><%=c.getCategoryName()%></td>
              <td><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td>
              <td><span class="badge <%=c.statusBadge()%>"><%=c.getStatus().replace("_"," ")%></span></td>
              <td class="text-sm"><%=c.getAssignedToName()!=null&&!c.getAssignedToName().isEmpty()?c.getAssignedToName():"<span class='text-muted'>—</span>"%></td>
              <td class="text-sm text-muted"><%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%></td>
              <td class="text-sm text-muted"><%=c.getUpdatedAt()!=null?c.getUpdatedAt().toString().substring(0,10):""%></td>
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
