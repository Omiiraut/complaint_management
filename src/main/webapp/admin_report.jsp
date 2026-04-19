<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<Complaint> data=(List<Complaint>)request.getAttribute("data");
    List<Department> depts=(List<Department>)request.getAttribute("depts");
    Map<String,Integer> counts=(Map<String,Integer>)request.getAttribute("counts");
    if(counts==null)counts=new HashMap<>();
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Reports — Admin</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
<style>
@media print{
  .sidebar,.topbar,.filters,.no-print{display:none!important}
  .main{margin-left:0!important}
  .card{box-shadow:none!important;border:1px solid #ccc!important}
  body{font-size:12px}
}
</style>
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Complaint Reports</span>
      <div class="flex gap-1 no-print">
        <button onclick="exportCSV('report-table','complaint_report.csv')" class="btn btn-outline btn-sm">📥 Export CSV</button>
        <button onclick="window.print()" class="btn btn-outline btn-sm">🖨 Print</button>
      </div>
    </header>
    <div class="page">

      <!-- Summary stats -->
      <div class="stats mb-3">
        <div class="stat"><div class="stat-ic ic-total">📊</div><div><div class="stat-n"><%=counts.getOrDefault("TOTAL",0)%></div><div class="stat-l">Total</div></div></div>
        <div class="stat"><div class="stat-ic ic-pending">⏳</div><div><div class="stat-n"><%=counts.getOrDefault("PENDING",0)%></div><div class="stat-l">Pending</div></div></div>
        <div class="stat"><div class="stat-ic ic-resolved">✅</div><div><div class="stat-n"><%=counts.getOrDefault("RESOLVED",0)%></div><div class="stat-l">Resolved</div></div></div>
        <div class="stat"><div class="stat-ic ic-rejected">❌</div><div><div class="stat-n"><%=counts.getOrDefault("REJECTED",0)%></div><div class="stat-l">Rejected</div></div></div>
      </div>

      <!-- Filters -->
      <form method="get" action="<%=ctx%>/admin/report" class="filters fade-in no-print">
        <div class="fg">
          <label class="label">From Date</label>
          <input name="from" type="date" class="input" value="<%=request.getParameter("from")!=null?request.getParameter("from"):""%>">
        </div>
        <div class="fg">
          <label class="label">To Date</label>
          <input name="to" type="date" class="input" value="<%=request.getParameter("to")!=null?request.getParameter("to"):""%>">
        </div>
        <div class="fg">
          <label class="label">Status</label>
          <select name="status" class="input">
            <option value="">All</option>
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
            <option value="">All</option>
            <%String selD=request.getParameter("deptId");
              if(depts!=null)for(Department d:depts){%>
              <option value="<%=d.getId()%>" <%=String.valueOf(d.getId()).equals(selD)?"selected":""%>><%=d.getName()%></option>
            <%}%>
          </select>
        </div>
        <div class="fg" style="align-self:flex-end">
          <button type="submit" class="btn btn-primary">Generate</button>
          <a href="<%=ctx%>/admin/report" class="btn btn-outline">Reset</a>
        </div>
      </form>

      <!-- Report table -->
      <div class="card fade-in">
        <div class="card-hdr">
          <h2>Report Results (<%=data!=null?data.size():0%> records)</h2>
          <span class="text-sm text-muted">Generated: <%=new java.util.Date()%></span>
        </div>
        <div class="tbl-wrap">
          <%if(data==null||data.isEmpty()){%>
          <div class="empty"><div class="ei">📄</div><h3>No data for selected filters</h3><p>Adjust filters and generate again.</p></div>
          <%}else{%>
          <table id="report-table">
            <thead>
              <tr>
                <th>#ID</th><th>Student</th><th>Email</th><th>Class</th><th>Department</th>
                <th>Category</th><th>Subject</th><th>Priority</th><th>Status</th>
                <th>Assigned To</th><th>Filed</th><th>Resolved</th>
              </tr>
            </thead>
            <tbody>
            <%for(Complaint c:data){%>
            <tr>
              <td>#<%=c.getId()%></td>
              <td><%=c.getStudentName()%></td>
              <td class="text-sm"><%=c.getStudentEmail()%></td>
              <td class="text-sm"><%=c.getStudentClass()!=null?c.getStudentClass():""%></td>
              <td class="text-sm"><%=c.getDepartment()%></td>
              <td class="text-sm"><%=c.getCategoryName()%></td>
              <td class="truncate" style="max-width:150px"><%=c.getSubject()%></td>
              <td><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td>
              <td><span class="badge <%=c.statusBadge()%>"><%=c.getStatus().replace("_"," ")%></span></td>
              <td class="text-sm"><%=c.getAssignedToName()!=null&&!c.getAssignedToName().isEmpty()?c.getAssignedToName():"—"%></td>
              <td class="text-sm"><%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%></td>
              <td class="text-sm"><%=c.getResolvedAt()!=null?c.getResolvedAt().toString().substring(0,10):"—"%></td>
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
