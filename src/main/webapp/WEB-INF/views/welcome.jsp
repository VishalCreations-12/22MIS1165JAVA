<%@ include file="_header.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome</title>
    <style>
        .hero { max-width: 920px; margin: 40px auto; display: grid; grid-template-columns: 1fr 1fr; gap: 24px; }
        .panel { background: #ffffff; border: 1px solid var(--border); padding: 20px; border-radius: 6px; }
        .tabs { display: flex; gap: 8px; margin-bottom: 12px; }
        .tab { padding: 8px 12px; border: 1px solid var(--border); cursor: pointer; background: #f8fafc; }
        .tab.active { background: var(--accent); color: #fff; border-color: var(--accent); }
        .hidden { display: none; }
        .admin-card { background: #eef2ff; border: 1px solid #c7d2fe; }
    </style>
</head>
<body>
<div class="container" style="margin-top:24px;">
  <div class="card" style="margin-bottom:16px;">
      <h1 class="card-title" style="font-size:24px;">Student Complaint Portal</h1>
      <p style="color:var(--muted);">Register your issues and track resolution. Admin can manage statuses and view insights.</p>
  </div>
</div>
<div class="hero container">
    <div class="panel">
        <div class="tabs">
            <button id="tab-register" class="tab active" onclick="showTab('register')">Register</button>
            <button id="tab-login" class="tab" onclick="showTab('login')">Login</button>
        </div>
        <div id="register-pane">
            <form method="post" action="/signup">
                <label for="r-username">Username</label>
                <input type="text" id="r-username" name="username" required />
                <label for="r-password">Password</label>
                <input type="password" id="r-password" name="password" required />
                <div style="margin-top:12px;">
                    <button type="submit">Create Account</button>
                </div>
            </form>
        </div>
        <div id="login-pane" class="hidden">
            <form method="post" action="/login">
                <label for="l-username">Username</label>
                <input type="text" id="l-username" name="username" required />
                <label for="l-password">Password</label>
                <input type="password" id="l-password" name="password" required />
                <div style="margin-top:12px;">
                    <button type="submit">Login</button>
                </div>
            </form>
        </div>
    </div>

    <div class="panel admin-card">
        <h2>Admin Access</h2>
        <p>Admin can manage all complaints and statuses.</p>
        <form method="post" action="/login">
            <input type="hidden" name="username" value="admin" />
            <input type="hidden" name="password" value="admin" />
            <button type="submit">Login as Admin</button>
        </form>
        <p style="margin-top:8px;color:#475569;">Default: username <strong>admin</strong>, password <strong>admin</strong></p>
    </div>
</div>

<script>
    function showTab(which) {
        document.getElementById('register-pane').classList.toggle('hidden', which !== 'register');
        document.getElementById('login-pane').classList.toggle('hidden', which !== 'login');
        document.getElementById('tab-register').classList.toggle('active', which === 'register');
        document.getElementById('tab-login').classList.toggle('active', which === 'login');
    }
</script>
</body>
</html>


