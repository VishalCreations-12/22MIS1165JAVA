<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
<div class="container">
  <h1 style="margin-top:16px;">Admin Dashboard</h1>
  <div class="grid-3 section">
      <div class="card kpi"><div><div class="label">Open</div><div class="value">${openCount}</div></div><span class="badge badge-open">OPEN</span></div>
      <div class="card kpi"><div><div class="label">In Progress</div><div class="value">${inProgressCount}</div></div><span class="badge badge-progress">IN PROGRESS</span></div>
      <div class="card kpi"><div><div class="label">Resolved</div><div class="value">${resolvedCount}</div></div><span class="badge badge-resolved">RESOLVED</span></div>
  </div>

  <div class="card section">
      <div class="card-title">Complaints Status</div>
      <div style="display:flex; gap:24px; flex-wrap:wrap; justify-content: center;">
        <canvas id="pie" style="max-width:320px; max-height:320px;"></canvas>
        <canvas id="pie2" style="max-width:320px; max-height:320px;"></canvas>
      </div>
  </div>

  <div class="card section">
      <div class="card-title">Recent Complaints</div>
      <c:choose>
          <c:when test="${empty recent}">
              <div>No recent complaints.</div>
          </c:when>
          <c:otherwise>
              <table class="table table-striped table-hover">
                  <thead>
                      <tr>
                          <th>ID</th>
                          <th>Name</th>
                          <th>Department</th>
                          <th>Category</th>
                          <th>Status</th>
                          <th>By</th>
                          <th>Action</th>
                      </tr>
                  </thead>
                  <tbody>
                      <c:forEach items="${recent}" var="r">
                          <tr>
                              <td>${r.id}</td>
                              <td>${r.name}</td>
                              <td>${r.department}</td>
                              <td>${r.category}</td>
                              <td>
                                  <c:choose>
                                      <c:when test="${r.status == 'OPEN'}"><span class="badge badge-open">OPEN</span></c:when>
                                      <c:when test="${r.status == 'IN_PROGRESS'}"><span class="badge badge-progress">IN PROGRESS</span></c:when>
                                      <c:otherwise><span class="badge badge-resolved">RESOLVED</span></c:otherwise>
                                  </c:choose>
                              </td>
                              <td>${r.createdBy}</td>
                              <td><a class="btn btn-sm btn-outline-primary" href="/admin/complaints/${r.id}">View / Update</a></td>
                          </tr>
                      </c:forEach>
                  </tbody>
              </table>
          </c:otherwise>
      </c:choose>
  </div>
</div>
<script>
    const data = {
        labels: ['OPEN', 'IN_PROGRESS', 'RESOLVED'],
        datasets: [{
            data: [${openCount}, ${inProgressCount}, ${resolvedCount}],
            backgroundColor: ['#1d4ed8','#60a5fa','#93c5fd']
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


