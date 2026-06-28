<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<style>
    *{
        margin:0;
        padding:0;
        box-sizing:border-box;
        font-family: Arial, sans-serif;
    }

    body{
        min-height:100vh;
        background: linear-gradient(rgba(10,42,92,0.85), rgba(10,42,92,0.85)),
        url("https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=1600&q=80");
        background-size:cover;
        background-position:center;
        padding:40px;
    }

    .container{
        max-width:1300px;
        margin:auto;
        background:rgba(255,255,255,0.97);
        padding:30px;
        border-radius:18px;
        box-shadow:0 10px 30px rgba(0,0,0,0.25);
    }

    h1{
        text-align:center;
        color:#0a2a5c;
        margin-bottom:20px;
    }

    .top-links{
        text-align:center;
        margin-bottom:25px;
    }

    .top-links a{
        text-decoration:none;
        background:#1e63d5;
        color:white;
        padding:10px 20px;
        border-radius:8px;
        margin:0 8px;
        display:inline-block;
    }

    table{
        width:100%;
        border-collapse:collapse;
        margin-top:10px;
    }

    th, td{
        border:1px solid #ddd;
        padding:14px;
        text-align:center;
    }

    th{
        background:#0a2a5c;
        color:white;
    }

    tr:nth-child(even){
        background:#f5f8ff;
    }

    .btn{
        text-decoration:none;
        color:white;
        padding:8px 14px;
        border-radius:8px;
        font-size:14px;
        font-weight:bold;
    }

    .edit-btn{
        background:#28a745;
    }

    .delete-btn{
        background:#dc3545;
    }

    .no-data{
        text-align:center;
        font-size:20px;
        color:#555;
        padding:20px;
    }
</style>
</head>
<body>

<div class="container">
    <h1>All Students</h1>

    <div class="top-links">
        <a href="/">Dashboard</a>
        <a href="register">Add New Student</a>
    </div>

    <table>
        <tr>
            <th>Id</th>
            <th>Name</th>
            <th>Age</th>
            <th>Email</th>
            <th>Password</th>
            <th>Gender</th>
            <th>Address</th>
            <th>Actions</th>
        </tr>

        <c:choose>
            <c:when test="${not empty students}">
                <c:forEach var="s" items="${students}">
                    <tr>
                        <td>${s.id}</td>
                        <td>${s.name}</td>
                        <td>${s.age}</td>
                        <td>${s.email}</td>
                        <td>${s.password}</td>
                        <td>${s.gender}</td>
                        <td>${s.address}</td>
                        <td>
                            <a class="btn edit-btn" href="editStudent?id=${s.id}">Edit</a>
                            <a class="btn delete-btn" href="deleteStudent?id=${s.id}"
                               onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:when>

            <c:otherwise>
                <tr>
                    <td colspan="8" class="no-data">No Student Records Found</td>
                </tr>
            </c:otherwise>
        </c:choose>
    </table>
</div>

</body>
</html>