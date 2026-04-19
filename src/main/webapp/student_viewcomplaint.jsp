<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.cms.model.*,java.util.*" %>
<%  Complaint c=(Complaint)request.getAttribute("c");
    List<ComplaintLog> logs=(List<ComplaintLog>)request.getAttribute("logs");
    String ctx=request.getContextPath();
    boolean ok="1".equals(request.getParameter("ok")); %>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Complaint #<%=c.getId()%> — CMS</title>
<link rel="stylesheet" href="<%=ctx%>/css/style.css">
</head><body>
<div class="wrap">
  <%@ include file="_nav.jsp" %>
  <div class="main">
    <header class="topbar">
      <button id="menu-btn">☰</button>
      <span class="topbar-title">Complaint #<%=c.getId()%></span>
      <a href="<%=ctx%>/student/complaints" class="btn btn-outline btn-sm">← Back</a>
    </header>
    <div class="page">
      <%if(ok){%><div class="alert alert-success auto fade-in">✅ Complaint submitted successfully!</div><%}%>

      <div class="flex gap-2" style="align-items:flex-start;flex-wrap:wrap">

        <!-- Main content -->
        <div style="flex:1;min-width:300px;display:flex;flex-direction:column;gap:16px">
          <div class="card fade-in">
            <div class="card-hdr">
              <div>
                <h2><%=c.getSubject()%></h2>
                <div class="text-sm text-muted" style="margin-top:3px">Filed on <%=c.getCreatedAt()!=null?c.getCreatedAt().toString().substring(0,16):"—"%></div>
              </div>
              <span class="badge <%=c.statusBadge()%>" style="font-size:.75rem;padding:5px 12px"><%=c.getStatus().replace("_"," ")%></span>
            </div>
            <div class="card-body" style="color:var(--muted);font-size:.9rem;line-height:1.8">
              <%=c.getDescription().replace("\n","<br>")%>
            </div>
            <%if("RESOLVED".equals(c.getStatus())||"REJECTED".equals(c.getStatus())){%>
            <div style="padding:0 20px 20px">
              <div class="alert <%="RESOLVED".equals(c.getStatus())?"alert-success":"alert-danger"%>">
                <div><strong><%="RESOLVED".equals(c.getStatus())?"✅ Resolution":"❌ Rejection"%> Note:</strong><br>
                <%=c.getResolutionNote()!=null&&!c.getResolutionNote().isEmpty()?c.getResolutionNote():"No note provided."%></div>
              </div>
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

        <!-- Info sidebar -->
        <div style="width:280px;flex-shrink:0">
          <div class="card fade-in">
            <div class="card-hdr"><h2>Details</h2></div>
            <div class="card-body" style="font-size:.855rem">
              <table style="width:100%;border:none">
                <tr><td style="padding:7px 0;color:var(--muted);border:none;width:45%">ID</td><td style="padding:7px 0;font-weight:600;border:none">#<%=c.getId()%></td></tr>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Category</td><td style="padding:7px 0;border:none"><%=c.getCategoryName()%></td></tr>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Priority</td><td style="padding:7px 0;border:none"><span class="badge <%=c.priorityBadge()%>"><%=c.getPriority()%></span></td></tr>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Department</td><td style="padding:7px 0;border:none"><%=c.getDepartment()%></td></tr>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Assigned To</td>
                    <td style="padding:7px 0;border:none"><%=c.getAssignedToName()!=null&&!c.getAssignedToName().isEmpty()?c.getAssignedToName():"<span class='text-muted'>Not yet</span>"%></td></tr>
                <%if(c.getAssignedAt()!=null){%>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Assigned On</td><td style="padding:7px 0;border:none"><%=c.getAssignedAt().toString().substring(0,10)%></td></tr>
                <%}%>
                <%if(c.getResolvedAt()!=null){%>
                <tr><td style="padding:7px 0;color:var(--muted);border:none">Resolved On</td><td style="padding:7px 0;border:none"><%=c.getResolvedAt().toString().substring(0,10)%></td></tr>
                <%}%>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<script src="<%=ctx%>/js/app.js"></script>
</body></html>
