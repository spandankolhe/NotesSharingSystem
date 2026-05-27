<%@ page import="java.util.ArrayList" %>
<%@ page import="model.Note" %>
<%@ page import="dao.NoteDAO" %>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    NoteDAO dao = new NoteDAO();

    ArrayList<Note> notes;

    String search = request.getParameter("search");

    if (search != null && !search.trim().equals("")) {

        notes = dao.searchNotes(search);

    } else {

        notes = dao.getAllNotes();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Notes</title>

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial,sans-serif;
        }

        body{

            min-height:100vh;

            background:
            linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.8)),
            url('images/login.jpg');

            background-size:cover;
            background-position:center;

            color:white;

            padding:40px;
        }

        .container{

            width:95%;

            margin:auto;

            background:rgba(255,255,255,0.08);

            backdrop-filter:blur(12px);

            border:1px solid rgba(255,255,255,0.2);

            border-radius:25px;

            padding:40px;

            box-shadow:0 8px 32px rgba(0,0,0,0.3);
        }

        h2{

            text-align:center;

            margin-bottom:35px;

            font-size:38px;

            letter-spacing:1px;
        }

        .search-box{

            display:flex;

            justify-content:center;

            margin-bottom:35px;

            gap:15px;
        }

        .search-box input[type=text]{

            width:350px;

            padding:14px;

            border:none;

            outline:none;

            border-radius:12px;

            background:rgba(255,255,255,0.15);

            color:white;

            font-size:15px;
        }

        .search-box input[type=text]::placeholder{

            color:#ddd;
        }

        .search-box input[type=submit]{

            padding:14px 25px;

            border:none;

            border-radius:12px;

            background:linear-gradient(45deg,#007bff,#00c6ff);

            color:white;

            font-size:15px;

            font-weight:bold;

            cursor:pointer;

            transition:0.3s;
        }

        .search-box input[type=submit]:hover{

            transform:scale(1.05);
        }

        table{

            width:100%;

            border-collapse:collapse;

            overflow:hidden;

            border-radius:20px;
        }

        th{

            background:rgba(255,255,255,0.15);

            padding:18px;

            font-size:17px;
        }

        td{

            padding:18px;

            text-align:center;

            background:rgba(255,255,255,0.05);

            border-bottom:1px solid rgba(255,255,255,0.08);
        }

        tr:hover td{

            background:rgba(255,255,255,0.1);
        }

        .download-btn{

            text-decoration:none;

            padding:10px 18px;

            border-radius:10px;

            background:#28a745;

            color:white;

            font-weight:bold;

            transition:0.3s;
        }

        .download-btn:hover{

            background:#1e7e34;
        }

        .back{

            text-align:center;

            margin-top:35px;
        }

        .back a{

            text-decoration:none;

            color:white;

            font-weight:bold;

            font-size:16px;
        }

        .back a:hover{

            text-decoration:underline;
        }

    </style>

</head>

<body>

    <div class="container">

        <h2>All Uploaded Notes</h2>

        <form method="get"
              action="notes.jsp"
              class="search-box">

            <input type="text"
                   name="search"
                   placeholder="Search by subject">

            <input type="submit" value="Search">

        </form>

        <table>

            <tr>
                <th>Title</th>
                <th>Subject</th>
                <th>File</th>
                <th>Uploaded By</th>
            </tr>

            <%
                for (Note note : notes) {
            %>

            <tr>

                <td><%= note.getTitle() %></td>

                <td><%= note.getSubject() %></td>

                <td>

                    <a href="uploads/<%= note.getFilename() %>"
                       download
                       class="download-btn">

                        Download

                    </a>

                </td>

                <td><%= note.getUploadedBy() %></td>

            </tr>

            <%
                }
            %>

        </table>

        <div class="back">

            <a href="dashboard.jsp">
                ← Back to Dashboard
            </a>

        </div>

    </div>

</body>
</html>