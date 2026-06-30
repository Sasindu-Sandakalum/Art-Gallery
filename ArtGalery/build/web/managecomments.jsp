<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Manage Comments</title>
  <style>
    body { background: #115A77; color: white; font-family: Arial, Helvetica, sans-serif; margin: 0; }
    header { background: #144a70; padding: 15px; text-align: center; font-size: 20px; color: #2fb3ff; }
    table { width: 90%; margin: 20px auto; border-collapse: collapse; background: #144a70; }
    th, td { padding: 12px; border: 1px solid #2fb3ff; text-align: center; }
    th { background: #2fb3ff; color: #0e2b47; }
    a.btn { padding: 5px 10px; background: #2fb3ff; color: #0e2b47; border-radius: 5px; text-decoration: none; }
    a.btn:hover { background: #1d8fd1; color: white; }
  </style>
</head>
<body>
  <header>💬 Manage Comments</header>
  <table>
    <tr><th>ID</th><th>Post ID</th><th>User ID</th><th>Content</th><th>Actions</th></tr>
    <%
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/artgallery","root","your_password");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT id, post_id, user_id, content FROM comments");
        while(rs.next()){
    %>
      <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getInt("post_id") %></td>
        <td><%= rs.getInt("user_id") %></td>
        <td><%= rs.getString("content") %></td>
        <td>
          <a href="DeleteCommentServlet?id=<%= rs.getInt("id") %>" class="btn">Delete</a>
        </td>
      </tr>
    <%
        }
        con.close();
      } catch(Exception e) { out.println("<tr><td colspan='5'>Error loading comments</td></tr>"); }
    %>
  </table>
</body>
</html>
