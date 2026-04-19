<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<%  String ctx=request.getContextPath();
    Integer code=(Integer)request.getAttribute("javax.servlet.error.status_code");
    String msg=(String)request.getAttribute("javax.servlet.error.message"); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Error — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body style="background:var(--bg);display:flex;align-items:center;justify-content:center;min-height:100vh">
<div style="text-align:center;padding:40px">
  <div style="font-size:4rem;margin-bottom:12px"><%=code!=null&&code==404?"🔍":"⚠️"%></div>
  <h1 style="font-size:2rem;font-weight:700;margin-bottom:8px"><%=code!=null?code:"Error"%></h1>
  <p style="color:var(--muted);margin-bottom:24px"><%=code!=null&&code==404?"Page not found.":msg!=null?msg:"Something went wrong."%></p>
  <a href="<%=ctx%>/login" class="btn btn-primary">← Go Home</a>
</div>
</body></html>
