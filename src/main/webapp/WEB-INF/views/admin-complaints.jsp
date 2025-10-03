<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Complaints</title>
</head>
<body>
<div class="container">
  <h1 style="margin-top:16px;">Manage Complaints</h1>
  <c:choose>
      <c:when test="${empty complaints}">
          <div class="card" style="margin-top:16px;">No complaints submitted yet.</div>
      </c:when>
      <c:otherwise>
          <table class="table table-striped table-hover section">
              <thead>
              <tr>
                  <th>ID</th>
                  <th>Name</th>
                  <th>Department</th>
                  <th>Category</th>
                  <th>Description</th>
                  <th>Status</th>
                  <th>Created By</th>
                  <th>Actions</th>
              </tr>
              </thead>
              <tbody>
              <c:forEach items="${complaints}" var="c">
                  <tr>
                      <td><c:out value="${c.id}"/></td>
                      <td><c:out value="${c.name}"/></td>
                      <td><c:out value="${c.department}"/></td>
                      <td><c:out value="${c.category}"/></td>
                      <td><c:out value="${c.description}"/></td>
                      <td>
                          <c:choose>
                              <c:when test="${c.status == 'OPEN'}"><span class="badge badge-open">OPEN</span></c:when>
                              <c:when test="${c.status == 'IN_PROGRESS'}"><span class="badge badge-progress">IN PROGRESS</span></c:when>
                              <c:otherwise><span class="badge badge-resolved">RESOLVED</span></c:otherwise>
                          </c:choose>
                      </td>
                      <td><c:out value="${c.createdBy}"/></td>
                      <td>
                          <a class="btn btn-sm btn-outline-primary" href="/admin/complaints/${c.id}">View / Update</a>
                      </td>
                  </tr>
              </c:forEach>
              </tbody>
          </table>
      </c:otherwise>
  </c:choose>
</div>
</body>
</html>


