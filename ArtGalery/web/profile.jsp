<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, Servlets.DBConnection" %>
<%
    String currentUser = (String) session.getAttribute("username");
    if (currentUser == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String firstName = "", lastName = "", email = "", gender = "", bio = "This is my bio...";

    try {
        conn = DBConnection.getConnection();
        ps = conn.prepareStatement("SELECT firstName, lastName, userEmail, gender FROM user WHERE username=?");
        ps.setString(1, currentUser);
        rs = ps.executeQuery();
        if (rs.next()) {
            firstName = rs.getString("firstName");
            lastName = rs.getString("lastName");
            email = rs.getString("userEmail");
            gender = rs.getString("gender");
        }
        rs.close(); ps.close();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title><%= firstName %>'s Profile</title>
  <style>
    body { font-family: Arial; background:#144a70; color:white; margin:0; }
    .profile-header { background:#0d314a; padding:20px; }
    .container { width:70%; margin:20px auto; }
    .post { background:white; color:black; border-radius:10px; padding:15px; margin-bottom:20px; }
    .post img { width:100%; max-height:400px; object-fit:cover; border-radius:10px; }
    .upload-form { background:white; color:black; padding:15px; border-radius:10px; margin-bottom:20px; }
  </style>
</head>
<body>

<div class="profile-header">
  <h2><%= firstName %> <%= lastName %></h2>
  <p>Email: <%= email %></p>
  <p>Gender: <%= gender %></p>
  <p>Bio: <%= bio %></p>
</div>

<div class="container">
  <!-- Upload Post -->
  <div class="upload-form">
    <h3>Create New Post</h3>
    <form action="uploadpost" method="post" enctype="multipart/form-data">
      <input type="text" name="title" placeholder="Post Title" required><br><br>
      <textarea name="description" rows="4" style="width:100%;" placeholder="Write something..."></textarea><br><br>
      <input type="file" name="image" accept="image/*"><br><br>
      <button type="submit">Upload</button>
    </form>
  </div>

  <!-- User’s Posts -->
  <%
    ps = conn.prepareStatement("SELECT * FROM posts WHERE username=? ORDER BY date DESC, time DESC");
    ps.setString(1, currentUser);
    rs = ps.executeQuery();
    while (rs.next()) {
        String imageUrl = rs.getString("imageUrl");
  %>
    <div class="post">
      <b>@<%= rs.getString("username") %></b>
      <small><%= rs.getString("date") %> <%= rs.getString("time") %></small>
      <h3><%= rs.getString("title") %></h3>
      <p><%= rs.getString("content") %></p>
      <% if(imageUrl != null && !imageUrl.trim().isEmpty()) { %>
        <!-- Serve image via ImageServlet -->
        <img src="image?name=<%= imageUrl %>" alt="post image">
      <% } %>
    </div>
  <%
    }
  %>
</div>
</body>
</html>
<%
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(conn!=null) conn.close(); } catch(Exception e) {}
    }
%>
