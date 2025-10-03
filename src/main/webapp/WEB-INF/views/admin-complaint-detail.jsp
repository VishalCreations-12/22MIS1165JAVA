<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Complaint Detail</title>
</head>
<body>
<div class="container">
  <h1 style="margin-top:16px;">Complaint #${complaint.id}</h1>
  <div class="card section">
    <div class="grid-2">
      <div>
        <div class="card-title">Student</div>
        <div>${complaint.name} (${complaint.department})</div>
      </div>
      <div>
        <div class="card-title">Category</div>
        <div>${complaint.category}</div>
      </div>
    </div>
    <div class="section">
      <div class="card-title">Description</div>
      <div>${complaint.description}</div>
    </div>
    <div class="section">
      <div class="card-title">Current Status</div>
      <div>
        <c:choose>
          <c:when test="${complaint.status == 'OPEN'}"><span class="badge badge-open">OPEN</span></c:when>
          <c:when test="${complaint.status == 'IN_PROGRESS'}"><span class="badge badge-progress">IN PROGRESS</span></c:when>
          <c:otherwise><span class="badge badge-resolved">RESOLVED</span></c:otherwise>
        </c:choose>
      </div>
    </div>
    <div class="section">
      <div class="card-title">Admin Reply</div>
      <div>${complaint.adminMessage}</div>
    </div>
  </div>

  <div class="card section">
    <div class="card-title">Update Status & Reply</div>
    <form method="post" action="/admin/complaints/status" class="grid-2">
      <input type="hidden" name="id" value="${complaint.id}" />
      <select name="status">
        <c:forEach items="${statuses}" var="s">
          <option value="${s}" ${complaint.status == s ? 'selected' : ''}>${s}</option>
        </c:forEach>
      </select>
      <input type="text" name="adminMessage" placeholder="Reply/message" value="${complaint.adminMessage}" />
      <button type="submit" class="btn btn-primary">Save</button>
      <a href="/admin/complaints" class="btn btn-outline-primary">Back</a>
    </form>
  </div>
</div>
</body>
</html>


