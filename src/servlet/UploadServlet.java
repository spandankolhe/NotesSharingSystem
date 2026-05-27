package servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import javax.servlet.http.HttpSession;

import dao.NoteDAO;
import model.Note;

@WebServlet("/UploadServlet")
@MultipartConfig
public class UploadServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String user = (String) session.getAttribute("user");

        String title = request.getParameter("title");
        String subject = request.getParameter("subject");

        Part filePart = request.getPart("file");

        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") 
                + File.separator + "uploads";

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        String filePath = uploadPath + File.separator + fileName;

        filePart.write(filePath);

        Note note = new Note();

        note.setTitle(title);
        note.setSubject(subject);
        note.setFilename(fileName);
        note.setFilepath(filePath);
        note.setUploadedBy(user);

        NoteDAO dao = new NoteDAO();

        boolean status = dao.uploadNote(note);

        if (status) {

            response.setContentType("text/html");

            response.getWriter().println(

                "<html>" +

                "<head>" +

                "<title>Upload Success</title>" +

                "<style>" +

                "*{" +
                "margin:0;" +
                "padding:0;" +
                "box-sizing:border-box;" +
                "font-family:Arial,sans-serif;" +
                "}" +

                "body{" +
                "height:100vh;" +
                "display:flex;" +
                "justify-content:center;" +
                "align-items:center;" +
                "background:linear-gradient(rgba(0,0,0,0.7),rgba(0,0,0,0.8)),url(images/login.jpg);" +
                "background-size:cover;" +
                "background-position:center;" +
                "color:white;" +
                "}" +

                ".box{" +
                "width:450px;" +
                "padding:45px;" +
                "border-radius:25px;" +
                "background:rgba(255,255,255,0.08);" +
                "backdrop-filter:blur(12px);" +
                "border:1px solid rgba(255,255,255,0.2);" +
                "box-shadow:0 8px 32px rgba(0,0,0,0.3);" +
                "text-align:center;" +
                "}" +

                "h1{" +
                "font-size:34px;" +
                "margin-bottom:20px;" +
                "color:#00ff99;" +
                "}" +

                "p{" +
                "font-size:17px;" +
                "margin-bottom:35px;" +
                "color:#ddd;" +
                "}" +

                ".btn{" +
                "display:inline-block;" +
                "margin:10px;" +
                "padding:14px 24px;" +
                "border-radius:12px;" +
                "text-decoration:none;" +
                "color:white;" +
                "font-weight:bold;" +
                "transition:0.3s;" +
                "}" +

                ".btn:hover{" +
                "transform:scale(1.05);" +
                "}" +

                ".view{" +
                "background:#007bff;" +
                "}" +

                ".upload{" +
                "background:#28a745;" +
                "}" +

                ".dash{" +
                "background:#ff9800;" +
                "}" +

                "</style>" +

                "</head>" +

                "<body>" +

                "<div class='box'>" +

                "<h1>Upload Successful!</h1>" +

                "<p>Your notes have been uploaded successfully.</p>" +

                "<a href='notes.jsp' class='btn view'>View Notes</a>" +

                "<a href='upload.jsp' class='btn upload'>Upload More</a>" +

                "<a href='dashboard.jsp' class='btn dash'>Dashboard</a>" +

                "</div>" +

                "</body>" +

                "</html>"

            );

        } else {

            response.getWriter().println("Upload Failed!");

        }
    }
}