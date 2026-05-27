<%@ page import="javax.servlet.http.HttpSession" %>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Upload Notes</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{

            min-height:100vh;

            display:flex;
            justify-content:center;
            align-items:center;

            background:
            linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
            url('images/login.jpg');

            background-size:cover;
            background-position:center;
        }

        .container{

            width:450px;

            padding:40px;

            border-radius:25px;

            background:rgba(255,255,255,0.08);

            backdrop-filter:blur(12px);

            border:1px solid rgba(255,255,255,0.2);

            box-shadow:0 8px 32px rgba(0,0,0,0.3);

            color:white;
        }

        h2{

            text-align:center;

            margin-bottom:35px;

            font-size:34px;

            letter-spacing:1px;
        }

        label{

            display:block;

            margin-bottom:10px;

            font-size:16px;

            font-weight:bold;
        }

        input[type=text],
        input[type=file]{

            width:100%;

            padding:14px;

            margin-bottom:25px;

            border:none;

            outline:none;

            border-radius:12px;

            background:rgba(255,255,255,0.15);

            color:white;

            font-size:15px;
        }

        input[type=file]{

            cursor:pointer;
        }

        input[type=file]::file-selector-button{

            border:none;

            padding:10px 18px;

            border-radius:8px;

            background:#007bff;

            color:white;

            cursor:pointer;

            margin-right:15px;
        }

        input[type=submit]{

            width:100%;

            padding:14px;

            border:none;

            border-radius:12px;

            background:linear-gradient(45deg,#007bff,#00c6ff);

            color:white;

            font-size:18px;

            font-weight:bold;

            cursor:pointer;

            transition:0.4s;
        }

        input[type=submit]:hover{

            transform:scale(1.03);

            box-shadow:0 0 15px rgba(0,198,255,0.6);
        }

        .back{

            text-align:center;

            margin-top:25px;
        }

        .back a{

            color:white;

            text-decoration:none;

            font-weight:bold;
        }

        .back a:hover{

            text-decoration:underline;
        }

    </style>

</head>

<body>

    <div class="container">

        <h2>Upload Notes</h2>

        <form action="UploadServlet"
              method="post"
              enctype="multipart/form-data">

            <label>Title</label>

            <input type="text"
                   name="title"
                   placeholder="Enter note title"
                   required>

            <label>Subject</label>

            <input type="text"
                   name="subject"
                   placeholder="Enter subject name"
                   required>

            <label>Select File</label>

            <input type="file"
                   name="file"
                   required>

            <input type="submit" value="Upload Notes">

        </form>

        <div class="back">

            <a href="dashboard.jsp">
                ← Back to Dashboard
            </a>

        </div>

    </div>

</body>
</html>