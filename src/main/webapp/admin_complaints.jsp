<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<Complaint> list=(List<Complaint>)request.getAttribute("list");
    List<Department> depts=(List<Department>)request.getAttribute("depts");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>All Complaints — Admin</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">All Complaints</span>
      <input id="search" type="text" class="input" style="width:210px" placeholder="🔍 Search…">
    </header>
    <div class="page">
      <!-- Filters -->
      <form method="get" action="<%=ctx%>/admin/complaints" class="filters fade-in">
        <div class="fg">
          <label class="label">Status</label>
          <select name="status" class="input">
            <option value="">All Statuses</option>
            <%String[] ss={"PENDING","ASSIGNED","IN_PROGRESS","RESOLVED","REJECTED"};
              String selS=request.getParameter("status");
              for(String s:ss){%>
              <option value="<%=s%>" <%=s.equals(selS)?"selected":""%>><%=s.replace("_"," ")%></option>
            <%}%>
          </select>
        </div>
        <div class="fg">
          <label class="label">Department</label>
          <select name="deptId" class="input">
            <option value="">All Departments</option>
            <%String selD=request.getParameter("deptId");
              if(depts!=null)for(Department d:depts){%>
              <option value="<%=d.getId()%>" <%=String.valueOf(d.getId()).equals(selD)?"selected":""%>><%=d.getName()%></option>
            <%}%>
          </select>
        </div>
        <div class="fg" style="align-self:flex-end">
          <button type="submit" class="btn btn-primary">Filter</button>
          <a href="<%=ctx%>/admin/complaints" class="btn btn-outline">Reset</a>
        </div>
      </form>

      <div class="card fade-in">
        <div class="card-hdr">
          <h2>Complaints (<%=list!=null?list.size():0%> found)</h2>
          <a href="<%=ctx%>/admin/report" class="btn btn-outline btn-sm">📊 Report</a>
        </div>
        <div class="tbl-wrap">
          <%if(list==null||list.isEmpty()){%>
          <div class="empty"><div class="ei">📭</div><h3>No complaints found</h3></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Student</th><th>Dept</th><th>Subject</th><th>Category</th><th>Priority</th><th>Status</th><th>Assigned To</th><th>Filed</th><th></th></tr></thead>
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
              <td class="text-sm"><%=c.getAssignedToName()!=null&&!c.getAssignedToName().isEmpty()?c.getAssignedToName():"<span class='text-muted'>—</span>"%></td>
              <td class="text-sm text-muted"><%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%></td>
              <td><a href="<%=ctx%>/admin/view-complaint?id=<%=c.getId()%>" class="btn btn-outline btn-sm">View</a></td>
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
