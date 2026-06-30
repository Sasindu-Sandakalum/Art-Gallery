<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Manage Posts</title>
  <style>
    body { background: #115A77; color: white; font-family: Arial, Helvetica, sans-serif; margin: 0; }
    header { background: #144a70; padding: 15px; text-align: center; font-size: 20px; color: #2fb3ff; }
    table { width: 90%; margin: 20px auto; border-collapse: collapse; background: #144a70; }
    th, td { padding: 12px; border: 1px solid #2fb3ff; text-align: center; }
    th { background: #2fb3ff; color: #0e2b47; }
    img { width: 80px; height: 60px; object-fit: cover; border-radius: 5px; }
    a.btn { padding: 5px 10px; background: #2fb3ff; color: #0e2b47; border-radius: 5px; text-decoration: none; }
    a.btn:hover { background: #1d8fd1; color: white; }
  </style>
</head>
<body>
  <header>🖼️ Manage Posts</header>
  <table>
    <tr><th>ID</th><th>Title</th><th>Artist</th><th>Image</th><th>Actions</th></tr>
    <%
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/artgallery","root","your_password");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT id, title, artist, image_url FROM posts");
        while(rs.next()){
    %>
      <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("title") %></td>
        <td><%= rs.getString("artist") %></td>
        <td><img src="<%= rs.getString("image_url") %>" alt="art"></td>
        <td>
          <a href="DeletePostServlet?id=<%= rs.getInt("id") %>" class="btn">Delete</a>
        </td>
      </tr>
    <%
        }
        con.close();
      } catch(Exception e) { out.println("<tr><td colspan='5'>Error loading posts</td></tr>"); }
    %>
  </table>
</body>
</html>
