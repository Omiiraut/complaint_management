<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.User" %>
<% User u=(User)session.getAttribute("user");
   if(u!=null){if(u.isAdmin())response.sendRedirect(request.getContextPath()+"/admin/dashboard");
   else if(u.isStaff())response.sendRedirect(request.getContextPath()+"/staff/dashboard");
   else response.sendRedirect(request.getContextPath()+"/student/dashboard");return;}
   String err=(String)request.getAttribute("error");
   String ok=(String)request.getAttribute("success");
   String ctx=request.getContextPath();
%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Login — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div id="progress-bar"></div>
<div id="ajax-spinner"><span class="spin-ic"></span>Loading…</div>

<div class="auth-page">
  <div class="auth-left fade-in">
    <div style="font-size:3rem;margin-bottom:16px">🎓</div>
    <h1 style="font-size:1.8rem;font-weight:700;margin-bottom:8px">Complaint Management System</h1>
    <p style="opacity:.7;max-width:320px;margin-bottom:32px">Your college. Your voice. Tracked and resolved transparently.</p>
    <div style="display:flex;gap:24px;font-size:.8rem;opacity:.6">
      <span>🔒 Secure</span><span>📊 Trackable</span><span>⚡ Fast</span>
    </div>
  </div>

  <div class="auth-panel fade-in" style="animation-delay:.1s">
    <div style="width:100%;max-width:360px">
      <h2 style="font-size:1.45rem;font-weight:700;margin-bottom:4px">Welcome back</h2>
      <p class="text-muted text-sm mb-2">Sign in to your portal</p>

      <%if(err!=null){%><div class="alert alert-danger auto">⚠️ <%=err%></div><%}%>
      <%if(ok!=null){%><div class="alert alert-success auto">✅ <%=ok%></div><%}%>

      <form action="<%=ctx%>/login" method="post" id="login-form">
        <div class="fg">
          <label class="label">Email <span class="req">*</span></label>
          <input name="email" type="email" class="input" placeholder="you@college.edu" required autofocus>
        </div>
        <div class="fg">
          <label class="label">Password <span class="req">*</span></label>
          <div style="position:relative">
            <input id="pwd" name="password" type="password" class="input" placeholder="Enter password" required style="padding-right:40px">
            <button type="button" onclick="togglePwd('pwd')" style="position:absolute;right:11px;top:50%;transform:translateY(-50%);background:none;border:none;cursor:pointer;font-size:.95rem;opacity:.5">👁</button>
          </div>
        </div>
        <button type="submit" class="btn btn-primary btn-block btn-lg" style="margin-top:6px">Sign In →</button>
      </form>

      <div style="display:flex;align-items:center;gap:10px;color:var(--muted);font-size:.78rem;margin:14px 0">
        <div style="flex:1;height:1px;background:var(--border)"></div>or<div style="flex:1;height:1px;background:var(--border)"></div>
      </div>

      <a href="<%=ctx%>/register" class="btn btn-outline btn-block">🎓 Register as Student</a>
      <p class="text-muted text-sm" style="text-align:center;margin-top:16px">Admin &amp; Staff accounts are created by the administrator.</p>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
</body></html>
