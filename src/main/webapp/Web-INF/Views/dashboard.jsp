<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<style>
    *{
        margin:0;
        padding:0;
        box-sizing:border-box;
        font-family: Arial, sans-serif;
    }
    body{
        min-height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background: linear-gradient(rgba(10,42,92,0.7), rgba(10,42,92,0.7)),
        url("https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1600&q=80");
        background-size:cover;
        background-position:center;
    }
    .dashboard{
        width:90%;
        max-width:1100px;
        background:rgba(255,255,255,0.95);
        border-radius:20px;
        padding:50px;
        box-shadow:0 12px 30px rgba(0,0,0,0.25);
        text-align:center;
    }
    .dashboard h1{
        color:#0a2a5c;
        font-size:42px;
        margin-bottom:15px;
    }
    .dashboard p{
        color:#444;
        font-size:18px;
        margin-bottom:40px;
    }
    .card-container{
        display:flex;
        justify-content:center;
        gap:30px;
        flex-wrap:wrap;
    }
    .card{
        width:280px;
        background:white;
        border-radius:16px;
        padding:30px;
        box-shadow:0 8px 20px rgba(0,0,0,0.15);
        transition:0.3s;
    }
    .card:hover{
        transform:translateY(-8px);
    }
    .card h2{
        color:#0a2a5c;
        margin-bottom:15px;
    }
    .card p{
        font-size:16px;
        color:#555;
        margin-bottom:20px;
    }
    .card a{
        text-decoration:none;
        display:inline-block;
        background:#1e63d5;
        color:white;
        padding:12px 24px;
        border-radius:10px;
        font-weight:bold;
    }
    .card a:hover{
        background:#0a4bb3;
    }
</style>
</head>
<body>

<div class="dashboard">
    <h1>Student Management System</h1>
    <p>Manage student records with register, view, update and delete operations.</p>

    <div class="card-container">
        <div class="card">
            <h2>Register Student</h2>
            <p>Add a new student into the system with all details.</p>
            <a href="register">Go to Register</a>
        </div>

        <div class="card">
            <h2>View Students</h2>
            <p>See all student records, update or delete student details.</p>
            <a href="students">View All Students</a>
        </div>
    </div>
</div>

</body>
</html>