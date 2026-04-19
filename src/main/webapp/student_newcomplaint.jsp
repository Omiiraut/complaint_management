<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%  Map<String,String> cats=(Map<String,String>)request.getAttribute("categories");
    String err=(String)request.getAttribute("error");
    String ctx=request.getContextPath(); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>New Complaint — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">File New Complaint</span>
    </header>
    <div class="page">
      <div class="page-hdr fade-in">
        <h1>Submit a Complaint</h1>
        <p>Describe your issue clearly. It will be assigned to the right department.</p>
      </div>

      <%if(err!=null){%><div class="alert alert-danger fade-in"><%=err%></div><%}%>

      <div class="card fade-in" style="max-width:680px">
        <div class="card-body">
          <form action="<%=ctx%>/student/new-complaint" method="post" id="complaint-form">

            <div class="form-grid">
              <div class="fg">
                <label class="label">Category <span class="req">*</span></label>
                <select name="catId" class="input" required>
                  <option value="">— Select —</option>
                  <%if(cats!=null)for(Map.Entry<String,String> e:cats.entrySet()){%>
                    <option value="<%=e.getKey()%>"><%=e.getValue()%></option>
                  <%}%>
                </select>
              </div>
              <div class="fg">
                <label class="label">Priority <span class="req">*</span></label>
                <select name="priority" class="input" required>
                  <option value="LOW">🟢 Low</option>
                  <option value="MEDIUM" selected>🔵 Medium</option>
                  <option value="HIGH">🟠 High</option>
                  <option value="URGENT">🔴 Urgent</option>
                </select>
              </div>
            </div>

            <div class="fg">
              <label class="label">Subject <span class="req">*</span></label>
              <input name="subject" type="text" class="input" maxlength="255"
                     placeholder="Brief title of your complaint" required>
            </div>

            <div class="fg">
              <label class="label">Description <span class="req">*</span></label>
              <textarea name="desc" class="input" rows="6" maxlength="2000" required
                        placeholder="Explain in detail — include dates, locations, names if relevant…"></textarea>
              <div class="form-hint char-count">0/2000</div>
            </div>

            <div class="flex gap-1" style="justify-content:flex-end">
              <a href="<%=ctx%>/student/dashboard" class="btn btn-outline">Cancel</a>
              <button type="submit" class="btn btn-primary" id="submit-btn">Submit Complaint →</button>
            </div>
          </form>
        </div>
      </div>

      <div class="alert alert-info fade-in" style="max-width:680px;margin-top:14px">
        <div>ℹ️ <strong>What happens next?</strong> Your complaint will be reviewed by the admin and assigned to the relevant staff. You can track status from your dashboard.</div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
<script>
/* Show spinner on submit */
document.getElementById('complaint-form').addEventListener('submit', function() {
  var btn = document.getElementById('submit-btn');
  btn.disabled = true;
  btn.textContent = 'Submitting…';
  showSpinner(); startProgress();
});
</script>
</body></html>
