<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .cards { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
        .card { background: #ffffff; color: #0a2540; padding: 16px; border: 1px solid #e5e7eb; }
        .chart { max-width: 560px; }
    </style>
</head>
<body>
<div class="container">
  <h1 style="margin-top:16px;">Your Complaints Overview</h1>
  <div class="grid-3 section">
      <div class="card"><div class="card-title">Open</div><div style="font-size:28px;font-weight:800;">${openCount}</div></div>
      <div class="card"><div class="card-title">In Progress</div><div style="font-size:28px;font-weight:800;">${inProgressCount}</div></div>
      <div class="card"><div class="card-title">Resolved</div><div style="font-size:28px;font-weight:800;">${resolvedCount}</div></div>
  </div>
  <div class="card section">
      <div class="card-title">Your Complaints Status</div>
      <div style="display:flex; gap:24px; flex-wrap:wrap; justify-content: center;">
        <canvas id="pie" style="max-width:320px; max-height:320px;"></canvas>
        <canvas id="pie2" style="max-width:320px; max-height:320px;"></canvas>
      </div>
  </div>
</div>
<script>
    const data = {
        labels: ['OPEN', 'IN_PROGRESS', 'RESOLVED'],
        datasets: [{
            data: [${openCount}, ${inProgressCount}, ${resolvedCount}],
            backgroundColor: ['#1e3a8a','#2563eb','#93c5fd']
        }]
    };
    new Chart(document.getElementById('pie'), { type: 'pie', data });
    // category pie using server-provided categoryCounts
    const catLabels = [<c:forEach var="e" items="${categoryCounts}" varStatus="vs">'${e.key}'${vs.last ? '' : ','}</c:forEach>];
    const catValues = [<c:forEach var="e" items="${categoryCounts}" varStatus="vs">${e.value}${vs.last ? '' : ','}</c:forEach>];
    const pie2 = document.getElementById('pie2');
    if (pie2) {
      const data2 = { labels: catLabels, datasets: [{ data: catValues, backgroundColor: ['#4f46e5','#22c55e','#f59e0b','#ef4444','#06b6d4','#a78bfa'] }] };
      new Chart(pie2, { type: 'pie', data: data2 });
    }
</script>
</body>
</html>


