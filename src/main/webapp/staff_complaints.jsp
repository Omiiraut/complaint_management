<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<Complaint> list=(List<Complaint>)request.getAttribute("list");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Assigned Complaints — Staff</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Assigned Complaints</span>
      <input id="search" type="text" class="input" style="width:210px" placeholder="🔍 Search…">
    </header>
    <div class="page">
      <div class="card fade-in">
        <div class="tbl-wrap">
          <%if(list==null||list.isEmpty()){%>
          <div class="empty"><div class="ei">🎉</div><h3>No complaints assigned</h3><p>Nothing to handle right now.</p></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Student</th><th>Dept</th><th>Subject</th><th>Category</th><th>Priority</th><th>Status</th><th>Assigned</th><th></th></tr></thead>
            <tbody>
            <%for(Complaint c:list){%>
            <tr>
              <td><strong>#<%=c.getId()%></strong></td>
              <td>
                <div style="font-weight:500;font-size:.855rem"><%=c.getStudentName()%></div>
                <div class="text-sm text-muted"><%=c.getStudentClass()%></div>
              </td>
              <td class="text-sm"><%=c.getDepartment()%></td>
              <td class="truncate" style="max-width:160px"><%=c.getSubject()%></td>
              <td class="text-sm"><%=c.getCategoryName()%></td>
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
