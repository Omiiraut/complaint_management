/* ─── CMS Global JS ─────────────────────────────────────── */

/* Progress bar */
const bar = document.getElementById('progress-bar');
function startProgress() { if(bar){bar.style.width='0';bar.style.transition='none';setTimeout(()=>{bar.style.transition='width 2s';bar.style.width='80%'},10)} }
function doneProgress()  { if(bar){bar.style.width='100%';setTimeout(()=>{bar.style.width='0';bar.style.transition='none'},400)} }

/* Spinner */
const spinner = document.getElementById('ajax-spinner');
function showSpinner() { if(spinner) spinner.classList.add('show') }
function hideSpinner() { if(spinner) spinner.classList.remove('show') }

/* AJAX helper — returns Promise<{ok, data|html}> */
function ajax(url, method='GET', body=null) {
  showSpinner(); startProgress();
  return fetch(url, {
    method,
    headers: body instanceof FormData ? {} : {'Content-Type':'application/x-www-form-urlencoded'},
    body
  })
  .then(r => r.text())
  .then(t => { doneProgress(); hideSpinner(); return t; })
  .catch(e => { doneProgress(); hideSpinner(); console.error(e); });
}

/* Live table search */
function initTableSearch(inputId, tableId) {
  const inp = document.getElementById(inputId);
  const tbl = document.getElementById(tableId);
  if (!inp || !tbl) return;
  inp.addEventListener('input', () => {
    const q = inp.value.toLowerCase();
    tbl.querySelectorAll('tbody tr').forEach(row => {
      row.style.display = row.textContent.toLowerCase().includes(q) ? '' : 'none';
    });
  });
}

/* Confirm before destructive action */
function confirmAction(msg, formOrFn) {
  if (!confirm(msg)) return false;
  if (typeof formOrFn === 'function') formOrFn();
  else if (formOrFn && formOrFn.submit) formOrFn.submit();
  return true;
}

/* Auto-dismiss alerts */
function autoDismiss(ms=4000) {
  document.querySelectorAll('.alert.auto').forEach(a => {
    setTimeout(() => { a.style.transition='opacity .5s'; a.style.opacity='0'; setTimeout(()=>a.remove(),500); }, ms);
  });
}

/* Password toggle */
function togglePwd(id) {
  const f = document.getElementById(id);
  if (!f) return;
  f.type = f.type === 'password' ? 'text' : 'password';
}

/* CSV export from any table with id */
function exportCSV(tableId, filename='report.csv') {
  const rows = document.querySelectorAll('#'+tableId+' tr');
  const lines = Array.from(rows).map(r =>
    Array.from(r.querySelectorAll('th,td')).map(c=>'"'+c.innerText.replace(/"/g,'""')+'"').join(',')
  );
  const a = Object.assign(document.createElement('a'),{
    href: URL.createObjectURL(new Blob([lines.join('\n')],{type:'text/csv'})),
    download: filename
  });
  a.click();
}

/* Sidebar mobile toggle */
document.addEventListener('DOMContentLoaded', () => {
  autoDismiss();

  const sidebar  = document.getElementById('sidebar');
  const overlay  = document.getElementById('sb-overlay');
  const menuBtn  = document.getElementById('menu-btn');

  if (menuBtn) menuBtn.addEventListener('click', () => {
    sidebar.classList.toggle('open');
    overlay.classList.toggle('show');
  });
  if (overlay) overlay.addEventListener('click', () => {
    sidebar.classList.remove('open');
    overlay.classList.remove('show');
  });

  /* Highlight active nav link */
  const path = location.pathname;
  document.querySelectorAll('.sb-link').forEach(a => {
    const href = a.getAttribute('href') || '';
    if (href && path.includes(href.split('?')[0]) && href !== '/') a.classList.add('active');
  });

  /* Init default table search */
  initTableSearch('search', 'main-table');

  /* Animate stat numbers (count-up) */
  document.querySelectorAll('.stat-n').forEach(el => {
    const target = parseInt(el.textContent, 10);
    if (isNaN(target) || target === 0) return;
    let start = 0;
    const step = Math.ceil(target / 20);
    const t = setInterval(() => {
      start += step;
      if (start >= target) { el.textContent = target; clearInterval(t); }
      else el.textContent = start;
    }, 40);
  });

  /* Character counter */
  document.querySelectorAll('textarea[maxlength]').forEach(ta => {
    const max = parseInt(ta.getAttribute('maxlength'));
    const hint = ta.nextElementSibling;
    if (!hint || !hint.classList.contains('char-count')) return;
    ta.addEventListener('input', () => hint.textContent = ta.value.length+'/'+max);
  });
});

/* AJAX: submit a form without page reload, inject response into targetId */
function ajaxForm(formEl, targetId, afterFn) {
  formEl.addEventListener('submit', e => {
    e.preventDefault();
    const fd = new FormData(formEl);
    const body = new URLSearchParams(fd).toString();
    ajax(formEl.action, formEl.method.toUpperCase(), body).then(html => {
      const target = document.getElementById(targetId);
      if (target) { target.innerHTML = html; target.querySelectorAll('.stat-n').forEach(el=>{el.style.opacity=0;requestAnimationFrame(()=>{el.style.transition='opacity .4s';el.style.opacity=1})}); }
      if (afterFn) afterFn(html);
    });
  });
}

/* AJAX: load URL into a container div */
function loadInto(url, containerId, callback) {
  ajax(url).then(html => {
    const el = document.getElementById(containerId);
    if (el) el.innerHTML = html;
    if (callback) callback(html);
  });
}
