<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<style>
    :root {
        --bg: #f6f9fc; --card: #ffffff; --fg: #0f172a; --muted: #64748b; --accent: #2563eb;
        --accent-600: #1d4ed8; --accent-100: #dbeafe; --border: #e2e8f0; --success: #16a34a; --warn: #f59e0b;
    }
    body { font-family: Inter, Arial, sans-serif; background: var(--bg); color: var(--fg); margin: 0; }
    .container { max-width: 1080px; margin: 0 auto; padding: 24px; }
    a { color: var(--accent); text-decoration: none; }
    a:hover { text-decoration: underline; }
    .nav-wrap { background: #ffffff; border-bottom: 1px solid var(--border); }
    .nav { display: flex; gap: 16px; align-items: center; height: 64px; }
    .brand { font-weight: 700; color: var(--fg); }
    .spacer { flex: 1; }
    button, .btn { background: var(--accent); color: #fff; border: none; padding: 10px 16px; cursor: pointer; border-radius: 6px; }
    .btn-outline { background: transparent; color: var(--accent); border: 1px solid var(--accent); }
    .btn-ghost { background: transparent; color: var(--fg); }
    input[type=text], input[type=password], textarea, select {
        width: 100%; padding: 12px; background: #fff; color: var(--fg); border: 1px solid var(--border); border-radius: 6px;
    }
    label { display: block; margin-top: 12px; font-weight: 600; color: var(--muted); }
    .grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
    .grid-2 { display: grid; grid-template-columns: repeat(2, 1fr); gap: 16px; }
    .card { background: var(--card); border: 1px solid var(--border); border-radius: 8px; padding: 16px; }
    .card-title { font-weight: 700; margin-bottom: 8px; }
    .kpi { display:flex; align-items:center; justify-content: space-between; }
    .kpi .value { font-size: 28px; font-weight: 800; }
    .kpi .label { color: var(--muted); }
    table { width: 100%; border-collapse: collapse; margin-top: 1rem; background: var(--card); border: 1px solid var(--border); }
    th, td { border-bottom: 1px solid var(--border); padding: 12px; }
    th { background: #f8fafc; text-align: left; font-weight: 600; }
    .badge { display: inline-block; padding: 4px 10px; border-radius: 9999px; font-size: 12px; font-weight: 600; }
    .badge-open { background: var(--accent-100); color: var(--accent); }
    .badge-progress { background: #fffbeb; color: var(--warn); border: 1px solid #fde68a; }
    .badge-resolved { background: #ecfdf5; color: var(--success); border: 1px solid #bbf7d0; }
    .section { margin-top: 24px; }
    .error { color: #b91c1c; }
</style>
<div class="nav-wrap">
  <div class="container nav">
      <a class="brand" href="/">College Complaints</a>
      <a href="/student/dashboard">Dashboard</a>
      <a href="/complaints/new">New Complaint</a>
      <a href="/complaints">Complaints</a>
      <a href="/admin/dashboard">Admin</a>
      <div class="spacer"></div>
      <c:choose>
          <c:when test="${not empty sessionScope.user}">
              <span>Signed in as ${sessionScope.user.username}</span>
              <form method="post" action="/logout" style="display:inline;margin-left:8px;">
                  <button class="btn-outline" type="submit">Logout</button>
              </form>
          </c:when>
          <c:otherwise>
              <a class="btn-ghost" href="/login">Login</a>
              <a class="btn" href="/signup" style="margin-left:8px;">Sign up</a>
          </c:otherwise>
      </c:choose>
  </div>
</div>

<!-- Bootstrap CSS/JS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


