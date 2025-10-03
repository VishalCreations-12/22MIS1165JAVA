<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Complaints</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 2rem; }
        .container { max-width: 900px; margin: 0 auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
        th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f7f7f7; text-align: left; }
        caption { text-align: left; font-weight: 600; font-size: 1.25rem; }
        .actions { margin-top: 16px; }
    </style>
</head>
<body>
<div class="container">
    <h1 style="margin-top:16px;">Submitted Complaints</h1>
    <div class="actions" style="margin-top:8px;">
        <a class="btn" href="/complaints/new">Submit another complaint</a>
    </div>
    <c:choose>
        <c:when test="${empty complaints}">
            <p>No complaints submitted yet.</p>
        </c:when>
        <c:otherwise>
            <table class="table table-striped table-hover section">
                <caption>All Complaints</caption>
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Created By</th>
                    <th>Admin Reply</th>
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
                        <td><c:out value="${c.adminMessage}"/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>



