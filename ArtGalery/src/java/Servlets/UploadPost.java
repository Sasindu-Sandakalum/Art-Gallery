package Servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.Files;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;

@WebServlet("/uploadpost")
@MultipartConfig
public class UploadPost extends HttpServlet {

    // Permanent folder for uploads
    private static final String UPLOAD_DIR = "C:\\Users\\pramu\\OneDrive\\Pictures\\ArtGalleryUploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = (String) request.getSession().getAttribute("username");
        if (username == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");

        Part filePart = request.getPart("image");
        String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();

        // Ensure folder exists
        File uploadDir = new File(UPLOAD_DIR);
        if (!uploadDir.exists()) uploadDir.mkdir();

        // Save file permanently
        File file = new File(uploadDir, fileName);
        try (InputStream input = filePart.getInputStream()) {
            Files.copy(input, file.toPath());
        }

        // Save filename in DB
        String imageUrl = fileName;

        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO posts (username, title, content, imageUrl, date, time) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, title);
            ps.setString(3, description);
            ps.setString(4, imageUrl);
            ps.setDate(5, java.sql.Date.valueOf(LocalDate.now()));
            ps.setTime(6, java.sql.Time.valueOf(LocalTime.now()));
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("dashboard.jsp");
    }
}
