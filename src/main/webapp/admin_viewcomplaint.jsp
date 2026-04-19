<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  Complaint c=(Complaint)request.getAttribute("c");
    List<User> staff=(List<User>)request.getAttribute("staff");
    List<ComplaintLog> logs=(List<ComplaintLog>)request.getAttribute("logs");
    String ctx=request.getContextPath();
    String ok=request.getParameter("ok"); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Complaint #<%=c.getId()%> — Admin</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Complaint #<%=c.getId()%></span>
      <a href="<%=ctx%>/admin/complaints" class="btn btn-outline btn-sm">← Back</a>
    </header>
    <div class="page">
      <%if("assigned".equals(ok)){%><div class="alert alert-success auto fade-in">✅ Complaint assigned successfully.</div><%}%>

      <div class="flex gap-2" style="align-items:flex-start;flex-wrap:wrap">

        <!-- Left: detail + timeline -->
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
            <%if(c.getResolutionNote()!=null&&!c.getResolutionNote().isEmpty()){%>
            <div style="padding:0 20px 20px">
              <div class="alert alert-success"><strong>Resolution Note:</strong> <%=c.getResolutionNote()%></div>
            </div>
            <%}%>
          </div>

          <!-- Timeline -->
          <div class="card fade-in">
            <div class="card-hdr"><h2>Activity Timeline</h2></div>
            <div class="card-body">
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

        <!-- Right: info + assign panel -->
        <div style="width:300px;flex-shrink:0;display:flex;flex-direction:column;gap:16px">

          <div class="card fade-in">
            <div class="card-hdr"><h2>Complaint Info</h2></div>
            <div class="card-body" style="font-size:.855rem">
              <table style="width:100%;border:none">
                <tr><td style="padding:6px 0;color:var(--muted);border:none;width:45%">ID</td><td style="padding:6px 0;font-weight:600;border:none">#<%=c.getId()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Category</td><td style="padding:6px 0;border:none"><%=c.getCategoryName()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Priority</td><td style="padding:6px 0;border:none"><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Student</td><td style="padding:6px 0;border:none"><%=c.getStudentName()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Email</td><td style="padding:6px 0;border:none;font-size:.78rem"><%=c.getStudentEmail()%></td></tr>
                <tr><td style="padding:6px 0;color:var(--muted);border:none">Assigned To</td>
                    <td style="padding:6px 0;border:none" id="assigned-name">
                      <%=c.getAssignedToName()!=null&&!c.getAssignedToName().isEmpty()?c.getAssignedToName():"<span class='text-muted'>Not assigned</span>"%>
                    </td>
                </tr>
              </table>
            </div>
          </div>

          <!-- Assign form with AJAX -->
          <%if(!"RESOLVED".equals(c.getStatus())&&!"REJECTED".equals(c.getStatus())){%>
          <div class="card fade-in">
            <div class="card-hdr"><h2><%=c.getAssignedTo()>0?"Re-assign":"Assign"%> to Staff</h2></div>
            <div class="card-body">
              <div id="assign-msg"></div>
              <form id="assign-form" action="<%=ctx%>/admin/assign" method="post">
                <input type="hidden" name="cid" value="<%=c.getId()%>">
                <div class="fg">
                  <label class="label">Staff Member <span class="req">*</span></label>
                  <select name="staffId" id="staff-sel" class="input" required>
                    <option value="">— Choose —</option>
                    <%if(staff!=null)for(User s:staff){%>
                      <option value="<%=s.getId()%>" <%=s.getId()==c.getAssignedTo()?"selected":""%>>
                        <%=s.getName()%> (<%=s.getDepartmentName()%>)
                      </option>
                    <%}%>
                  </select>
                </div>
                <button type="submit" id="assign-btn" class="btn btn-primary btn-block">
                  <%=c.getAssignedTo()>0?"Re-assign Complaint":"Assign Complaint"%>
                </button>
              </form>
            </div>
          </div>
          <%}%>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
<script>
/* AJAX assign — updates UI without full reload */
var assignForm = document.getElementById('assign-form');
if (assignForm) {
  assignForm.addEventListener('submit', function(e) {
    e.preventDefault();
    var btn = document.getElementById('assign-btn');
    var sel = document.getElementById('staff-sel');
    var msg = document.getElementById('assign-msg');
    if (!sel.value) { msg.innerHTML='<div class="alert alert-danger">Please select a staff member.</div>'; return; }

    btn.disabled = true; btn.textContent = 'Assigning…';
    showSpinner(); startProgress();

    var body = new URLSearchParams(new FormData(assignForm)).toString();
    fetch(assignForm.action, { method:'POST', headers:{'Content-Type':'application/x-www-form-urlencoded'}, body:body })
      .then(function(r) {
        doneProgress(); hideSpinner();
        /* Show success inline then reload after 1.2s */
        var name = sel.options[sel.selectedIndex].text;
        msg.innerHTML = '<div class="alert alert-success auto">✅ Assigned to ' + name + '</div>';
        document.getElementById('assigned-name').textContent = name;
        btn.textContent = 'Re-assign Complaint';
        btn.disabled = false;
        setTimeout(function() { location.reload(); }, 1500);
      })
      .catch(function() { doneProgress(); hideSpinner(); btn.disabled=false; btn.textContent='Assign Complaint'; });
  });
}
</script>
</body></html>
