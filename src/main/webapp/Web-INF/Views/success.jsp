<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>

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
        background: linear-gradient(rgba(10,42,92,0.8), rgba(10,42,92,0.8)),
        url("https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1600&q=80");
        background-size:cover;
        background-position:center;
    }

    .box{
        background:white;
        width:500px;
        padding:40px;
        border-radius:18px;
        text-align:center;
        box-shadow:0 10px 30px rgba(0,0,0,0.25);
    }

    .box h1{
        color:#28a745;
        margin-bottom:20px;
    }

    .box p{
        font-size:20px;
        margin-bottom:30px;
        color:#333;
    }

    .box a{
        text-decoration:none;
        background:#1e63d5;
        color:white;
        padding:12px 22px;
        border-radius:10px;
        margin:0 8px;
        display:inline-block;
        font-weight:bold;
    }
</style>
</head>
<body>

<div class="box">
    <h1>Success</h1>
    <p>${student}</p>

    <a href="/">Dashboard</a>
    <a href="students">View Students</a>
</div>

</body>
</html>