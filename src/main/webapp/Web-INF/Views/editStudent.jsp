<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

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
        url("https://images.unsplash.com/photo-1513258496099-48168024aec0?auto=format&fit=crop&w=1600&q=80");
        background-size:cover;
        background-position:center;
        padding:20px;
    }

    .form-box{
        width:100%;
        max-width:700px;
        background:white;
        padding:35px;
        border-radius:18px;
        box-shadow:0 10px 30px rgba(0,0,0,0.25);
    }

    .form-box h2{
        text-align:center;
        color:#0a2a5c;
        margin-bottom:25px;
        font-size:32px;
    }

    .top-links{
        text-align:center;
        margin-bottom:20px;
    }

    .top-links a{
        text-decoration:none;
        color:#1e63d5;
        font-weight:bold;
        margin:0 10px;
    }

    table{
        width:100%;
        border-spacing:0 18px;
    }

    td{
        font-size:18px;
        color:#222;
    }

    td:first-child{
        width:130px;
        font-weight:bold;
    }

    input[type="text"],
    input[type="number"],
    input[type="email"],
    input[type="password"],
    textarea{
        width:100%;
        padding:12px 14px;
        border:1px solid #ccc;
        border-radius:10px;
        outline:none;
        font-size:16px;
    }

    textarea{
        resize:none;
    }

    .btn-row{
        text-align:center;
        padding-top:10px;
    }

    input[type="submit"]{
        background:#1e63d5;
        color:white;
        border:none;
        padding:14px 35px;
        font-size:18px;
        border-radius:10px;
        cursor:pointer;
        width:220px;
        font-weight:bold;
    }

    .gender-group{
        display:flex;
        gap:20px;
        align-items:center;
    }
</style>
</head>
<body>

<div class="form-box">
    <div class="top-links">
        <a href="/">Dashboard</a> |
        <a href="students">View Students</a>
    </div>

    <h2>Edit Student</h2>

    <form action="updateStudent" method="post">
        <table>
            <tr>
                <td>Id</td>
                <td><input type="number" name="id" value="${student.id}" readonly></td>
            </tr>
            <tr>
                <td>Name</td>
                <td><input type="text" name="name" value="${student.name}" required></td>
            </tr>
            <tr>
                <td>Age</td>
                <td><input type="number" name="age" value="${student.age}" required></td>
            </tr>
            <tr>
                <td>Email</td>
                <td><input type="email" name="email" value="${student.email}" required></td>
            </tr>
            <tr>
                <td>Password</td>
                <td><input type="password" name="password" value="${student.password}" required></td>
            </tr>
            <tr>
                <td>Gender</td>
                <td class="gender-group">
                    <label>
                        <input type="radio" name="gender" value="Male" ${student.gender == 'Male' ? 'checked' : ''}> Male
                    </label>
                    <label>
                        <input type="radio" name="gender" value="Female" ${student.gender == 'Female' ? 'checked' : ''}> Female
                    </label>
                    <label>
                        <input type="radio" name="gender" value="Other" ${student.gender == 'Other' ? 'checked' : ''}> Other
                    </label>
                </td>
            </tr>
            <tr>
                <td>Address</td>
                <td><textarea rows="5" name="address" required>${student.address}</textarea></td>
            </tr>
            <tr>
                <td colspan="2" class="btn-row">
                    <input type="submit" value="Update Student">
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>