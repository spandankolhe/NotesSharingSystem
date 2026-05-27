package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.Note;
import util.DBConnection;

public class NoteDAO {

    Connection con;

    // Upload Note
    public boolean uploadNote(Note note) {

        boolean status = false;

        try {

            con = DBConnection.getConnection();

            String sql = "INSERT INTO notes(title, subject, filename, filepath, uploaded_by) VALUES(?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, note.getTitle());
            ps.setString(2, note.getSubject());
            ps.setString(3, note.getFilename());
            ps.setString(4, note.getFilepath());
            ps.setString(5, note.getUploadedBy());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Get All Notes
    public ArrayList<Note> getAllNotes() {

        ArrayList<Note> list = new ArrayList<>();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM notes";

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Note note = new Note();

                note.setTitle(rs.getString("title"));
                note.setSubject(rs.getString("subject"));
                note.setFilename(rs.getString("filename"));
                note.setFilepath(rs.getString("filepath"));
                note.setUploadedBy(rs.getString("uploaded_by"));

                list.add(note);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Search Notes By Subject
    public ArrayList<Note> searchNotes(String subject) {

        ArrayList<Note> list = new ArrayList<>();

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM notes WHERE subject LIKE ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "%" + subject + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Note note = new Note();

                note.setTitle(rs.getString("title"));
                note.setSubject(rs.getString("subject"));
                note.setFilename(rs.getString("filename"));
                note.setFilepath(rs.getString("filepath"));
                note.setUploadedBy(rs.getString("uploaded_by"));

                list.add(note);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}