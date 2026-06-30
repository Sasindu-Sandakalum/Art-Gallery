/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 *
 * @author pramu
 */
public class LikeServlet extends HttpServlet {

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
        
        int postId = Integer.parseInt(request.getParameter("postId"));
        String currentUser = (String) request.getSession().getAttribute("username");

        try (Connection con = DBConnection.getConnection()) {
            // Check if user already liked
            try (PreparedStatement ps = con.prepareStatement("SELECT * FROM likes WHERE postId=? AND username=?")) {
                ps.setInt(1, postId);
                ps.setString(2, currentUser);
                try (ResultSet rs = ps.executeQuery()) {
                    if(rs.next()) {
                        // Already liked, remove like
                        try (PreparedStatement del = con.prepareStatement("DELETE FROM likes WHERE postId=? AND username=?")) {
                            del.setInt(1, postId);
                            del.setString(2, currentUser);
                            del.executeUpdate();
                        }
                    } else {
                        // Add like
                        try (PreparedStatement ins = con.prepareStatement("INSERT INTO likes(postId, username) VALUES (?, ?)")) {
                            ins.setInt(1, postId);
                            ins.setString(2, currentUser);
                            ins.executeUpdate();
                        }
                    }
                }
            }

            // Return updated like count
            int count = 0;
            try (PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM likes WHERE postId=?")) {
                ps.setInt(1, postId);
                try (ResultSet rs = ps.executeQuery()) {
                    if(rs.next()) count = rs.getInt(1);
                }
            }

            response.setContentType("text/plain");
            response.getWriter().write(String.valueOf(count));

        } catch(Exception e) {
            e.printStackTrace();
        }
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
