<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  Complaint c=(Complaint)request.getAttribute("c");
    List<ComplaintLog> logs=(List<ComplaintLog>)request.getAttribute("logs");
    String ctx=request.getContextPath();
    boolean ok="1".equals(request.getParameter("ok")); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Complaint #<%=c.getId()%> — Staff</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Complaint #<%=c.getId()%></span>
      <a href="<%=ctx%>/staff/complaints" class="btn btn-outline btn-sm">← Back</a>
    </header>
    <div class="page">
      <%if(ok){%><div class="alert alert-success auto fade-in">✅ Status updated successfully.</div><%}%>

      <div class="flex gap-2" style="align-items:flex-start;flex-wrap:wrap">

        <!-- Complaint detail + timeline -->
        <div style="flex:1;min-width:300px;display:flex;flex-direction:column;gap:16px">
          <div class="card fade-in">
            <div class="card-hdr">
              <div>
                <h2><%=c.getSubject()%></h2>
                <div class="text-sm text-muted" style="margin-top:3px">
                  By <strong><%=c.getStudentName()%></strong> (<%=c.getDepartment()%> · <%=c.getStudentClass()%>)
                  · Filed <%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,10):""%>
                </div>
              </div>
              <span class="badge <%=c.statusBadge()%>" style="font-size:.75rem;padding:5px 12px"><%=c.getStatus().replace("_"," ")%></span>
            </div>
            <div class="card-body" style="color:var(--muted);font-size:.9rem;line-height:1.8">
              <%=c.getDescription().replace("\n","<br>")%>
            </div>
          </div>

          <!-- Activity Timeline - auto-refreshed via AJAX -->
          <div class="card fade-in" id="timeline-card">
            <div class="card-hdr"><h2>Activity Timeline</h2></div>
            <div class="card-body" id="timeline-body">
              <%if(logs==null||logs.isEmpty()){%>
                <p class="text-muted text-sm">No activity yet.</p>
              <%}else{%>
              <div class="timeline">
                <%for(ComplaintLog l:logs){%>
                <div class="tl-item">
                  <div class="tl-meta"><%=l.getActorName()%> &nbsp;·&nbsp; <%=l.getCreatedAt()!=null?l.getCreatedAt().toString().substring(0,16):""%></div>
                  <div class="tl-action"><%=l.getAction()%></div>
                  <%if(l.getNote()!=null&&!l.getNote().isEmpty()){%>
                    <div class="tl-note"><%=l.getNote()%></div>
                  <%}%>
                </div>
                <%}%>
              </div>
              <%}%>
            </div>
          </div>
        </div>

        <!-- Action panel -->
        <div style="width:300px;flex-shrink:0;display:flex;flex-direction:column;gap:16px">

          <!-- Details -->
          <div class="card fade-in">
            <div class="card-hdr"><h2>Details</h2></div>
            <div class="card-body" style="font-size:.855rem">
              <table style="width:100%;border:none">
                <tr><td style="padding:6px 0;color:var(--muted);border:none;width:45%">Category</td><td style="padding:6px 0;border:none"><%=c.getCategoryName()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Priority</td><td style="padding:6px 0;border:none"><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Student</td><td style="padding:6px 0;border:none"><%=c.getStudentName()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Email</td><td style="padding:6px 0;border:none;font-size:.78rem"><%=c.getStudentEmail()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Assigned</td><td style="padding:6px 0;border:none"><%=c.getAssignedAt()!=null?c.getAssignedAt().toString().substring(0,10):"—"%></td></tr>
              </table>
            </div>
          </div>

          <!-- Update status form -->
          <%if(!"RESOLVED".equals(c.getStatus())&&!"REJECTED".equals(c.getStatus())){%>
          <div class="card fade-in">
            <div class="card-hdr"><h2>Update Status</h2></div>
            <div class="card-body">
              <form id="update-form" action="<%=ctx%>/staff/update-complaint" method="post">
                <input type="hidden" name="cid" value="<%=c.getId()%>">

                <div class="fg">
                  <label class="label">New Status <span class="req">*</span></label>
                  <select name="status" id="status-sel" class="input" required onchange="toggleNote(this.value)">
                    <option value="">— Select —</option>
                    <option value="IN_PROGRESS" <%="IN_PROGRESS".equals(c.getStatus())?"selected":""%>>🔧 In Progress</option>
                    <option value="RESOLVED">✅ Resolved</option>
                    <option value="REJECTED">❌ Rejected</option>
                  </select>
                </div>

                <div class="fg" id="note-group">
                  <label class="label">Note / Resolution <span class="req" id="note-req" style="display:none">*</span></label>
                  <textarea name="note" id="note-field" class="input" rows="4" maxlength="1000"
                            placeholder="Describe what was done or reason for rejection…"></textarea>
                  <div class="form-hint char-count">0/1000</div>
                </div>

                <button type="submit" id="update-btn" class="btn btn-success btn-block">Update Status</button>
              </form>
            </div>
          </div>
          <%}else{%>
          <div class="alert alert-<%="RESOLVED".equals(c.getStatus())?"success":"danger"%> fade-in">
            <div><strong><%="RESOLVED".equals(c.getStatus())?"✅ Resolved":"❌ Rejected"%></strong><br>
            <%=c.getResolutionNote()!=null&&!c.getResolutionNote().isEmpty()?c.getResolutionNote():"No note."%></div>
          </div>
          <%}%>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
<script>
function toggleNote(val) {
  var req = document.getElementById('note-req');
  var field = document.getElementById('note-field');
  if (val === 'RESOLVED' || val === 'REJECTED') {
    req.style.display = 'inline';
    field.required = true;
  } else {
    req.style.display = 'none';
    field.required = false;
  }
}

/* AJAX status update — updates badge + timeline without full page reload */
var form = document.getElementById('update-form');
if (form) {
  form.addEventListener('submit', function(e) {
    e.preventDefault();
    var btn = document.getElementById('update-btn');
    btn.disabled = true; btn.textContent = 'Updating…';
    showSpinner(); startProgress();

    var body = new URLSearchParams(new FormData(form)).toString();
    fetch(form.action, { method: 'POST', headers: {'Content-Type':'application/x-www-form-urlencoded'}, body: body })
      .then(function(r) {
        doneProgress(); hideSpinner();
        if (r.redirected || r.ok) {
          /* reload just the current page to reflect new state */
          window.location.href = window.location.href.split('?')[0] + '?id=<%=c.getId()%>&ok=1';
        }
      })
      .catch(function() { doneProgress(); hideSpinner(); btn.disabled = false; btn.textContent = 'Update Status'; });
  });
}
</script>
</body></html>
