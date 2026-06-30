<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Manage Users</title>
  <style>
    body { background: #115A77; color: white; font-family: Arial, Helvetica, sans-serif; margin: 0; }
    header { background: #144a70; padding: 15px; text-align: center; font-size: 20px; color: #2fb3ff; }
    table { width: 90%; margin: 20px auto; border-collapse: collapse; background: #144a70; border-radius: 8px; overflow: hidden; }
    th, td { padding: 12px; border: 1px solid #2fb3ff; text-align: center; }
    th { background: #2fb3ff; color: #0e2b47; }
    
    /* Delete button */
    .btn-delete {
      background: #ff4d4d;
      color: white;
      border: none;
      padding: 6px 12px;
      border-radius: 5px;
      cursor: pointer;
      font-weight: bold;
    }
    .btn-delete:hover {
      background: #cc0000;
    }
  </style>
</head>
<body>
  <header>👤 Manage Users</header>
  <table>
    <tr><th>ID</th><th>Name</th><th>Email</th><th>Actions</th></tr>
    <%
      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/artgallery","root","your_password");
        Statement stmt = con.createStatement();
        ResultSet rs = stmt.executeQuery("SELECT id, first_name, last_name, email FROM users");
        while(rs.next()){
    %>
      <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("first_name") %> <%= rs.getString("last_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td>
          <form action="DeleteUserServlet" method="post" style="margin:0;" onsubmit="return confirm('Are you sure you want to delete this user?');">
            <input type="button" name="id" value="<%= rs.getInt("id") %>">
            <button type="submit" class="btn-delete">Delete</button>
          </form>
        </td>
      </tr>
    <%
        }
        con.close();
      } catch(Exception e) { out.println("<tr><td colspan='4'>Error loading users</td></tr>"); }
    %>
  </table>
</body>
</html>
