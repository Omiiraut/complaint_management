<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<User> list=(List<User>)request.getAttribute("list");
    List<Department> depts=(List<Department>)request.getAttribute("depts");
    String ctx=request.getContextPath();
    String ok=request.getParameter("ok"); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Staff Management — Admin</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Staff Management</span>
      <div class="flex gap-1">
        <input id="search" type="text" class="input" style="width:200px" placeholder="🔍 Search…">
        <a href="<%=ctx%>/admin/add-staff" class="btn btn-accent btn-sm">+ Add Staff</a>
      </div>
    </header>
    <div class="page">
      <%if("added".equals(ok)){%><div class="alert alert-success auto fade-in">✅ Staff member added successfully.</div><%}%>
      <%if("updated".equals(ok)){%><div class="alert alert-info auto fade-in">✅ Staff status updated.</div><%}%>

      <!-- Filter by dept -->
      <form method="get" action="<%=ctx%>/admin/staff" class="filters fade-in">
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
          <a href="<%=ctx%>/admin/staff" class="btn btn-outline">Reset</a>
        </div>
      </form>

      <div class="card fade-in">
        <div class="card-hdr">
          <h2>Staff Members (<%=list!=null?list.size():0%>)</h2>
        </div>
        <div class="tbl-wrap">
          <%if(list==null||list.isEmpty()){%>
          <div class="empty"><div class="ei">👤</div><h3>No staff found</h3>
            <a href="<%=ctx%>/admin/add-staff" class="btn btn-primary" style="margin-top:14px">Add First Staff</a></div>
          <%}else{%>
          <table id="main-table">
            <thead><tr><th>#</th><th>Name</th><th>Email</th><th>Department</th><th>Status</th><th>Joined</th><th>Actions</th></tr></thead>
            <tbody>
            <%for(User s:list){%>
            <tr>
              <td>#<%=s.getId()%></td>
              <td>
                <div class="flex flex-center gap-1">
                  <div style="width:30px;height:30px;background:var(--primary);border-radius:50%;display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;font-size:.78rem;flex-shrink:0">
                    <%=String.valueOf(s.getName().charAt(0)).toUpperCase()%>
                  </div>
                  <span style="font-weight:500"><%=s.getName()%></span>
                </div>
              </td>
              <td class="text-sm"><%=s.getEmail()%></td>
              <td class="text-sm"><%=s.getDepartmentName()%></td>
              <td><span class="badge <%=s.isActive()?"badge-green":"badge-grey"%>"><%=s.isActive()?"Active":"Inactive"%></span></td>
              <td class="text-sm text-muted"><%=s.getCreatedAt()!=null?s.getCreatedAt().toString().substring(0,10):"—"%></td>
              <td>
                <%if(s.isActive()){%>
                <form method="post" action="<%=ctx%>/admin/toggle-staff" style="display:inline" onsubmit="return confirm('Deactivate <%=s.getName()%>?')">
                  <input type="hidden" name="uid" value="<%=s.getId()%>">
                  <input type="hidden" name="action" value="deactivate">
                  <button type="submit" class="btn btn-danger btn-sm">Deactivate</button>
                </form>
                <%}else{%>
                <form method="post" action="<%=ctx%>/admin/toggle-staff" style="display:inline">
                  <input type="hidden" name="uid" value="<%=s.getId()%>">
                  <input type="hidden" name="action" value="activate">
                  <button type="submit" class="btn btn-success btn-sm">Activate</button>
                </form>
                <%}%>
              </td>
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
