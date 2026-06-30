/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Servlets;

import java.sql.Connection;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import Servlets.DBConnection;

/**
 *
 * @author USER
 */
@WebServlet("/userReg")
public class UserRegistration extends HttpServlet {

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
        
        try (Connection conn = DBConnection.getConnection()) {
            
            String firstName = request.getParameter("fName");
            String lastName = request.getParameter("lName");
            String email = request.getParameter("uEmail");
            String dob = request.getParameter("dob");
            String gender = request.getParameter("gender");
            String contactNo = request.getParameter("cntctNo");
            String username = request.getParameter("username");
            String password = request.getParameter("psswd");
            
            
            
            String sql = "INSERT INTO user (firstName, lastName, userEmail, dob, gender, cntctNo, username, psswd) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            
            PreparedStatement stmt = null;
            try {
                stmt = conn.prepareStatement(sql);
            } catch (SQLException ex) {
                Logger.getLogger(UserRegistration.class.getName()).log(Level.SEVERE, null, ex);
            }
            stmt.setString(1, firstName);
            stmt.setString(2, lastName);
            stmt.setString(3, email);
            stmt.setString(4, dob);
            stmt.setString(5, gender);
            stmt.setString(6, contactNo);
            stmt.setString(7, username);
            stmt.setString(8, password);
            
            int rowsInserted = stmt.executeUpdate();
            if (rowsInserted > 0) {
                // ✅ Signup successful → redirect to login page
                response.sendRedirect("index.jsp"); 
            } else {
                // If failed, stay on signup page with error
                request.setAttribute("errorMessage", "Signup failed, try again!");
                request.getRequestDispatcher("signup.jsp").forward(request, response);
            }
            

            // Close connection
            stmt.close();
                
            
        } 
        catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error:saasfsa " + e.getMessage());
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
