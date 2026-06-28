<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration Form</title>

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
        background: linear-gradient(rgba(10, 42, 92, 0.75), rgba(10, 42, 92, 0.75)),
        url("https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1600&q=80");
        background-size:cover;
        background-position:center;
        background-repeat:no-repeat;
    }

    .container{
        width:100%;
        max-width:1100px;
        display:flex;
        justify-content:space-between;
        align-items:center;
        gap:40px;
        padding:20px;
    }

    .left-section{
        width:35%;
        color:white;
        padding:20px;
    }

    .left-section h1{
        font-size:52px;
        line-height:1.2;
        margin-bottom:20px;
    }

    .left-section p{
        font-size:22px;
        line-height:1.6;
    }

    .form-box{
        width:60%;
        background:white;
        padding:35px 40px;
        border-radius:18px;
        box-shadow:0 10px 30px rgba(0,0,0,0.25);
    }

    .form-box h2{
        text-align:center;
        margin-bottom:25px;
        color:#0a2a5c;
        font-size:34px;
    }

    table{
        width:100%;
        border-spacing:0 18px;
    }

    td{
        font-size:18px;
        color:#222;
        vertical-align:middle;
    }

    td:first-child{
        width:140px;
        font-weight:bold;
    }

    input[type="text"],
    input[type="number"],
    input[type="email"],
    textarea{
        width:100%;
        padding:12px 14px;
        border:1px solid #ccc;
        border-radius:10px;
        outline:none;
        font-size:16px;
        transition:0.3s;
    }

    input[type="text"]:focus,
    input[type="number"]:focus,
    input[type="email"]:focus,
    textarea:focus{
        border-color:#1e63d5;
        box-shadow:0 0 8px rgba(30,99,213,0.3);
    }

    textarea{
        resize:none;
    }

    .gender-group{
        display:flex;
        gap:20px;
        align-items:center;
        font-size:16px;
    }

    .gender-group label{
        display:flex;
        align-items:center;
        gap:6px;
        font-weight:normal;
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
        transition:0.3s;
        width:220px;
        font-weight:bold;
    }

    input[type="submit"]:hover{
        background:#0a4bb3;
        transform:scale(1.03);
    }

    @media(max-width:900px){
        .container{
            flex-direction:column;
        }

        .left-section,
        .form-box{
            width:100%;
        }

        .left-section h1{
            font-size:38px;
            text-align:center;
        }

        .left-section p{
            text-align:center;
            font-size:18px;
        }
    }
</style>
</head>
<body>

<div class="container">

    <div class="left-section">
        <h1>Student<br>Management<br>System</h1>
        <p>Manage, monitor and maintain student records efficiently with a professional registration portal.</p>
    </div>

    <div class="form-box">
        <h2>Student Registration Form</h2>

        <form action="save" method="post">
            <table>
               
                <tr>
                    <td>Name</td>
                    <td><input type="text" name="name" placeholder="Enter student name"></td>
                </tr>
                <tr>
                    <td>Age</td>
                    <td><input type="number" name="age" placeholder="Enter age"></td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td><input type="email" name="email" placeholder="Enter email"></td>
                </tr>
                 <tr>
                    <td>Password</td>
<input type="password" name="password" placeholder="Enter Password">                </tr>
                <tr>
                    <td>Gender</td>
                    <td>
                        <div class="gender-group">
                            <label><input type="radio" name="gender" value="male"> Male</label>
                            <label><input type="radio" name="gender" value="female"> Female</label>
                            <label><input type="radio" name="gender" value="other"> Other</label>
                        </div>
                    </td>
                </tr>
                <tr>
                    <td>Address</td>
                    <td><textarea rows="5" name="address" placeholder="Enter address"></textarea></td>
                </tr>
                <tr>
                    <td colspan="2" class="btn-row">
                        <input type="submit" value="Register">
                    </td>
                </tr>
            </table>
        </form>
    </div>

</div>

</body>
</html>