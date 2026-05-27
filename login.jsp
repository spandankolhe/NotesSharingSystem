<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{

            height:100vh;

            display:flex;
            justify-content:center;
            align-items:center;

            background:url('images/login.jpg');
            background-size:cover;
            background-position:center;
            background-repeat:no-repeat;
        }

        .container{

            width:380px;

            padding:40px;

            border-radius:20px;

            background:rgba(255,255,255,0.15);

            border:1px solid rgba(255,255,255,0.3);

            backdrop-filter:blur(12px);

            -webkit-backdrop-filter:blur(12px);

            box-shadow:0 8px 32px rgba(0,0,0,0.3);

            color:white;
        }

        h2{

            text-align:center;

            margin-bottom:30px;

            font-size:32px;

            letter-spacing:1px;
        }

        label{

            font-size:15px;

            font-weight:bold;
        }

        input[type=email],
        input[type=password]{

            width:100%;

            padding:12px;

            margin-top:8px;
            margin-bottom:22px;

            border:none;

            outline:none;

            border-radius:10px;

            background:rgba(255,255,255,0.2);

            color:white;

            font-size:15px;
        }

        input::placeholder{
            color:#eee;
        }

        input[type=submit]{

            width:100%;

            padding:12px;

            border:none;

            border-radius:10px;

            background:#007bff;

            color:white;

            font-size:17px;

            cursor:pointer;

            transition:0.3s;
        }

        input[type=submit]:hover{

            background:#0056b3;

            transform:scale(1.02);
        }

        .register-link{

            text-align:center;

            margin-top:25px;

            font-size:15px;
        }

        .register-link a{

            color:#fff;

            text-decoration:none;

            font-weight:bold;
        }

        .register-link a:hover{

            text-decoration:underline;
        }

    </style>

</head>

<body>

    <div class="container">

        <h2>Login</h2>

        <form action="LoginServlet" method="post">

            <label>Email</label>

            <input type="email"
                   name="email"
                   placeholder="Enter your email"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Enter your password"
                   required>

            <input type="submit" value="Login">

        </form>

        <div class="register-link">

            Don't have an account?

            <br><br>

            <a href="register.jsp">Register Here</a>

        </div>

    </div>

</body>
</html>