/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author pramu
 */
@WebServlet("/userProfile")
public class UserProfileServlet extends HttpServlet {
    public static class Comment {
        public String username;
        public String body;
        public Timestamp createdAt;
        public Comment(String username, String body, Timestamp createdAt) {
            this.username = username;
            this.body = body;
            this.createdAt = createdAt;
        }
    }

    public static class Post {
        public int postId;
        public String username;
        public String title;
        public String content;
        public String imageUrl;
        public Timestamp createdAt;
        public int likeCount;
        public List<Comment> comments = new ArrayList<>();
    }


    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
        
        String currentUser = (String) request.getSession().getAttribute("username");
        if (currentUser == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        String selectedUser = request.getParameter("username");
        List<Post> posts = new ArrayList<>();
        List<String> users = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            // Fetch all users for sidebar
            try (PreparedStatement ps = con.prepareStatement("SELECT username FROM user")) {
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        users.add(rs.getString("username"));
                    }
                }
            }

            // Fetch posts of selected user
            if (selectedUser != null && !selectedUser.isEmpty()) {
                try (PreparedStatement ps = con.prepareStatement(
                        "SELECT postId, title, content, imageUrl, CONCAT(date,' ',time) AS createdAt FROM posts WHERE username=? ORDER BY date DESC, time DESC")) {
                    ps.setString(1, selectedUser);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            Post p = new Post();
                            p.postId = rs.getInt("postId");
                            p.username = selectedUser;
                            p.title = rs.getString("title");
                            p.content = rs.getString("content");
                            p.imageUrl = rs.getString("imageUrl");
                            p.createdAt = rs.getTimestamp("createdAt");

                            // Likes
                            try (PreparedStatement psL = con.prepareStatement("SELECT COUNT(*) FROM likes WHERE postId=?")) {
                                psL.setInt(1, p.postId);
                                try (ResultSet rsL = psL.executeQuery()) {
                                    if (rsL.next()) p.likeCount = rsL.getInt(1);
                                }
                            }

                            // Comments
                            try (PreparedStatement psC = con.prepareStatement("SELECT username, body, createdAt FROM comments WHERE postId=? ORDER BY createdAt ASC")) {
                                psC.setInt(1, p.postId);
                                try (ResultSet rsC = psC.executeQuery()) {
                                    while (rsC.next()) {
                                        p.comments.add(new Comment(rsC.getString("username"), rsC.getString("body"), rsC.getTimestamp("createdAt")));
                                    }
                                }
                            }

                            posts.add(p);
                        }
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("users", users);
        request.setAttribute("posts", posts);
        request.setAttribute("selectedUser", selectedUser);
        request.getRequestDispatcher("userProfile.jsp").forward(request, response);
    
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
