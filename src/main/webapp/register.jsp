<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.Department,java.util.List" %>
<%  List<Department> depts=(List<Department>)request.getAttribute("depts");
    String err=(String)request.getAttribute("error");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Register — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div id="progress-bar"></div>
<div id="ajax-spinner"><span class="spin-ic"></span>Loading…</div>

<div class="auth-page">
  <div class="auth-left fade-in">
    <div style="font-size:3rem;margin-bottom:16px">📋</div>
    <h1 style="font-size:1.8rem;font-weight:700;margin-bottom:8px">Student Registration</h1>
    <p style="opacity:.7;max-width:300px;margin-bottom:28px">Create your account to file and track campus complaints.</p>
    <ul style="list-style:none;font-size:.855rem;opacity:.75;line-height:2.1">
      <li>✅ File complaints anytime, anywhere</li>
      <li>✅ Real-time status tracking</li>
      <li>✅ See who's handling your complaint</li>
      <li>✅ Full activity timeline</li>
    </ul>
  </div>

  <div class="auth-panel fade-in" style="animation-delay:.1s;width:520px;overflow-y:auto;justify-content:flex-start;padding-top:48px">
    <div style="width:100%">
      <h2 style="font-size:1.4rem;font-weight:700;margin-bottom:4px">Create Account</h2>
      <p class="text-muted text-sm mb-2">Fill in your details to get started</p>

      <%if(err!=null){%><div class="alert alert-danger"><%=err%></div><%}%>

      <form action="<%=ctx%>/register" method="post" id="reg-form">
        <div class="form-grid">
          <div class="fg">
            <label class="label">Full Name <span class="req">*</span></label>
            <input name="name" type="text" class="input" placeholder="Your name" required>
          </div>
          <div class="fg">
            <label class="label">Email <span class="req">*</span></label>
            <input name="email" type="email" class="input" placeholder="Email" required>
          </div>
        </div>
        <div class="form-grid">
          <div class="fg">
            <label class="label">Department <span class="req">*</span></label>
            <select name="deptId" class="input" required>
              <option value="">— Select —</option>
              <%if(depts!=null)for(Department d:depts){%>
                <option value="<%=d.getId()%>"><%=d.getName()%></option>
              <%}%>
            </select>
          </div>
          <div class="fg">
            <label class="label">Class / Division</label>
            <input name="cls" type="text" class="input" placeholder="e.g. FY,SY,TY">
          </div>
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
        <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top:4px">Create Account →</button>
      </form>

      <div style="display:flex;align-items:center;gap:10px;color:var(--muted);font-size:.78rem;margin:14px 0">
        <div style="flex:1;height:1px;background:var(--border)"></div>already have an account?<div style="flex:1;height:1px;background:var(--border)"></div>
      </div>
      <a href="<%=ctx%>/login" class="btn btn-outline btn-block">Sign In</a>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
<script>
document.getElementById('reg-form').addEventListener('submit',e=>{
  if(document.getElementById('p1').value!==document.getElementById('p2').value){
    e.preventDefault();alert('Passwords do not match!');
  }
});
</script>
</body></html>
