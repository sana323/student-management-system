
<%@ page import="java.util.List" %>
<%@ page import="com.student.model.Student" %>

<!DOCTYPE html>
<html>
<head>
    <title>Student List</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f2f5fa;
            padding: 40px;
        }
        h1 {
            text-align: center;
            color: #243b64;
        }
        table {
            width: 100%;
            background: white;
            border-collapse: collapse;
            margin-top: 30px;
        }
        th, td {
            padding: 14px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background: #2563eb;
            color: white;
        }
        a {
            color: #2563eb;
            text-decoration: none;
        }
        .add {
            display: inline-block;
            margin-top: 20px;
            background: #2563eb;
            color: white;
            padding: 12px 20px;
            border-radius: 5px;
        }
    </style>
</head>
<body>

<h1>Student Records</h1>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Course</th>
        <th>Action</th>
    </tr>

    <%
        List<Student> students =
            (List<Student>) request.getAttribute("students");

        for (Student student : students) {
    %>
    <tr>
        <td><%= student.getId() %></td>
        <td><%= student.getName() %></td>
        <td><%= student.getEmail() %></td>
        <td><%= student.getCourse() %></td>
        <td>
            <a href="students?action=delete&id=<%= student.getId() %>">
                Delete
            </a>
        </td>
    </tr>
    <% } %>
</table>

<a class="add" href="add-student.jsp">Add New Student</a>

</body>
</html>
