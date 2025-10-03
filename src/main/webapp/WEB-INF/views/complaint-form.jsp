<%@ include file="_header.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Submit Complaint</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 2rem; }
        .container { max-width: 640px; margin: 0 auto; }
        label { display: block; margin-top: 12px; font-weight: bold; }
        input[type=text], textarea, select { width: 100%; padding: 8px; margin-top: 6px; }
        .error { color: #b00020; font-size: 0.9rem; }
        .actions { margin-top: 16px; }
        .actions button { padding: 8px 16px; }
        a { margin-left: 12px; }
    </style>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="data:,">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/modern-normalize/modern-normalize.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
</head>
<body>
<div class="container">
    <h1 style="margin-top:16px;">Student Complaint Form</h1>
    <div class="card section">
    <form:form method="post" modelAttribute="complaint" action="/complaints">
        <label for="name">Name</label>
        <form:input path="name" id="name" />
        <form:errors path="name" cssClass="error" />

        <label for="department">Department</label>
        <form:input path="department" id="department" />
        <form:errors path="department" cssClass="error" />

        <label for="category">Category</label>
        <form:select path="category" id="category">
            <form:option value="" label="-- Select Category --" />
            <form:option value="Wi-Fi" />
            <form:option value="Maintenance" />
            <form:option value="Mess" />
            <form:option value="Other" />
        </form:select>
        <form:errors path="category" cssClass="error" />

        <label for="description">Description</label>
        <form:textarea path="description" id="description" rows="5" />
        <form:errors path="description" cssClass="error" />

        <div class="actions" style="margin-top:12px; display:flex; gap:8px;">
            <button type="submit" class="btn btn-primary">Submit</button>
            <a class="btn btn-outline-primary" href="/complaints">View Complaints</a>
        </div>
    </form:form>
    </div>
</div>
</body>
</html>



