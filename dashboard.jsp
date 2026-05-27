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
    <title>Dashboard</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, sans-serif;
        }

        body{

            min-height:100vh;

            background:
            linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
            url('images/login.jpg');

            background-size:cover;
            background-position:center;

            color:white;
        }

        .navbar{

            width:100%;

            display:flex;

            justify-content:space-between;

            align-items:center;

            padding:20px 60px;

            background:rgba(255,255,255,0.08);

            backdrop-filter:blur(10px);

            border-bottom:1px solid rgba(255,255,255,0.2);
        }

        .logo{

            font-size:28px;

            font-weight:bold;

            letter-spacing:1px;
        }

        .logout-btn{

            text-decoration:none;

            background:#ff4b5c;

            padding:10px 20px;

            border-radius:10px;

            color:white;

            transition:0.3s;
        }

        .logout-btn:hover{

            background:#d63447;
        }

        .main{

            width:100%;

            padding:60px;

            display:flex;

            flex-direction:column;

            align-items:center;
        }

        .welcome-box{

            width:90%;

            padding:35px;

            border-radius:20px;

            background:rgba(255,255,255,0.08);

            backdrop-filter:blur(12px);

            border:1px solid rgba(255,255,255,0.2);

            box-shadow:0 8px 32px rgba(0,0,0,0.3);

            margin-bottom:50px;
        }

        .welcome-box h1{

            font-size:42px;

            margin-bottom:10px;
        }

        .welcome-box p{

            color:#ddd;

            font-size:18px;
        }

        .cards{

            width:90%;

            display:grid;

            grid-template-columns:repeat(auto-fit, minmax(300px,1fr));

            gap:35px;
        }

        .card{

            padding:40px;

            border-radius:25px;

            background:rgba(255,255,255,0.08);

            backdrop-filter:blur(12px);

            border:1px solid rgba(255,255,255,0.2);

            box-shadow:0 8px 32px rgba(0,0,0,0.3);

            transition:0.4s;
        }

        .card:hover{

            transform:translateY(-10px) scale(1.02);

            background:rgba(255,255,255,0.12);
        }

        .card h2{

            margin-bottom:20px;

            font-size:28px;
        }

        .card p{

            color:#ddd;

            line-height:1.6;

            margin-bottom:30px;
        }

        .card a{

            text-decoration:none;

            padding:12px 25px;

            border-radius:10px;

            color:white;

            font-weight:bold;

            display:inline-block;
        }

        .upload-btn{
            background:#007bff;
        }

        .upload-btn:hover{
            background:#0056b3;
        }

        .view-btn{
            background:#28a745;
        }

        .view-btn:hover{
            background:#1e7e34;
        }

    </style>

</head>

<body>

    <div class="navbar">

        <div class="logo">
            Notes Sharing System
        </div>

        <a href="LogoutServlet" class="logout-btn">
            Logout
        </a>

    </div>

    <div class="main">

        <div class="welcome-box">

            <h1>Welcome, <%= user %></h1>

            <p>
                Share knowledge, upload notes, and explore study materials
                from other students.
            </p>

        </div>

        <div class="cards">

            <div class="card">

                <h2>Upload Notes</h2>

                <p>
                    Upload PDFs, assignments, handwritten notes,
                    and study materials for others.
                </p>

                <a href="upload.jsp" class="upload-btn">
                    Upload Now
                </a>

            </div>

            <div class="card">

                <h2>Explore Notes</h2>

                <p>
                    Browse all uploaded notes and search notes
                    by subject quickly.
                </p>

                <a href="notes.jsp" class="view-btn">
                    View Notes
                </a>

            </div>

        </div>

    </div>

</body>
</html>