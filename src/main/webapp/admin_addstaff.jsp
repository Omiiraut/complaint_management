<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  List<Department> depts=(List<Department>)request.getAttribute("depts");
    String err=(String)request.getAttribute("error");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Add Staff — Admin</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Add Staff Member</span>
      <a href="<%=ctx%>/admin/staff" class="btn btn-outline btn-sm">← Back</a>
    </header>
    <div class="page">
      <div class="page-hdr fade-in">
        <h1>Add New Staff</h1>
        <p>Staff members can handle and resolve assigned complaints.</p>
      </div>

      <%if(err!=null){%><div class="alert alert-danger fade-in"><%=err%></div><%}%>

      <div class="card fade-in" style="max-width:560px">
        <div class="card-body">
          <form action="<%=ctx%>/admin/add-staff" method="post" id="add-form">
            <div class="form-grid">
              <div class="fg">
                <label class="label">Full Name <span class="req">*</span></label>
                <input name="name" type="text" class="input" placeholder="Staff Name" required>
              </div>
              <div class="fg">
                <label class="label">Email <span class="req">*</span></label>
                <input name="email" type="email" class="input" placeholder="staff@college.edu" required>
              </div>
            </div>
            <div class="fg">
              <label class="label">Department <span class="req">*</span></label>
              <select name="deptId" class="input" required>
                <option value="">— Select Department —</option>
                <%if(depts!=null)for(Department d:depts){%>
                  <option value="<%=d.getId()%>"><%=d.getName()%></option>
                <%}%>
              </select>
            </div>
            <div class="form-grid">
              <div class="fg">
                <label class="label">Password <span class="req">*</span></label>
                <div style="position:relative">
                  <input id="p1" name="pass" type="password" class="input" minlength="6" placeholder="Min 6 chars" required style="padding-right:40px">
                  <button type="button" onclick="togglePwd('p1')" style="position:absolute;right:11px;top:50%;transform:translateY(-50%);background:none;border:none;cursor:pointer;font-size:.95rem;opacity:.5">👁</button>
                </div>
              </div>
              <div class="fg">
                <label class="label">Confirm Password <span class="req">*</span></label>
                <input id="p2" name="confirm" type="password" class="input" placeholder="Re-enter" required>
              </div>
            </div>
            <div class="flex gap-1" style="justify-content:flex-end;margin-top:6px">
              <a href="<%=ctx%>/admin/staff" class="btn btn-outline">Cancel</a>
              <button type="submit" class="btn btn-primary">Add Staff Member</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
<script>
document.getElementById('add-form').addEventListener('submit', function(e) {
  if (document.getElementById('p1').value !== document.getElementById('p2').value) {
    e.preventDefault(); alert('Passwords do not match!');
  }
});
</script>
</body></html>
