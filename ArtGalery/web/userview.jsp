<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>View Users</title>
  <style>
    body {
      background: #0e2b47;
      color: white;
      font-family: Arial, Helvetica, sans-serif;
      margin: 0;
    }
    header {
      background: #144a70;
      padding: 15px;
      text-align: center;
      font-size: 22px;
      color: #2fb3ff;
      font-weight: bold;
    }
    table {
      width: 90%;
      margin: 30px auto;
      border-collapse: collapse;
      background: #144a70;
      border-radius: 8px;
      overflow: hidden;
    }
    th, td {
      padding: 12px;
      border: 1px solid #2fb3ff;
      text-align: center;
    }
    th {
      background: #2fb3ff;
      color: #0e2b47;
      font-weight: bold;
    }
    tr:nth-child(even) {
      background: #1c3d5a;
    }
  </style>
</head>
<body>
  <header>👥 User List (Admin View)</header>
  <table>
    <tr>
      <th>ID</th>
      <th>Name</th>
      <th>Email</th>
      <th>Registered On</th>
    </tr>
    <%
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
          "jdbc:mysql://localhost:3306/artgallery", "root", ""   // ✅ put your DB password
        );
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT id, first_name, last_name, email, created_at FROM users");

        while(rs.next()) {
    %>
    <tr>
      <td><%= rs.getInt("id") %></td>
      <td><%= rs.getString("first_name") %> <%= rs.getString("last_name") %></td>
      <td><%= rs.getString("email") %></td>
      <td><%= rs.getString("created_at") %></td>
    </tr>
    <%
        }
        con.close();
      } catch(Exception e) {
        out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
      }
    %>
  </table>
</body>
</html>
