<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.time.*, java.time.format.DateTimeFormatter, java.util.*, Servlets.DBConnection" %>
<%
    String currentUser = (String) session.getAttribute("username");
    if (currentUser == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    // Fetch users excluding the logged-in user
    List<String> usersList = new ArrayList<>();
    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT username FROM user WHERE username<>?")) {
        ps.setString(1, currentUser);
        try (ResultSet rs = ps.executeQuery()) {
            while(rs.next()) {
                usersList.add(rs.getString("username"));
            }
        }
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error fetching users: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Dashboard — ArtGallery</title>
    <style>
        body { margin:0; font-family: Arial, sans-serif; background:#144a70; color:white; display:flex; flex-wrap:wrap; }
        header { background:#0d314a; padding:15px; display:flex; justify-content:space-between; align-items:center; width:100%; box-sizing:border-box; }
        header a { color:white; margin-right:15px; text-decoration:none; }
        .sidebar { width:250px; background:#0e3a57; padding:20px; border-right:1px solid #115A77; box-sizing:border-box; }
        .sidebar h2 { color:#4da8ff; margin-top:0; }
        .sidebar ul { list-style:none; padding:0; max-height:400px; overflow-y:auto; }
        .sidebar li { padding:5px 0; border-bottom:1px solid #1c7ed6; font-size:14px; cursor:pointer; }
        .main { flex:1; padding:20px; overflow:auto; min-width:300px; box-sizing:border-box; }
        .container { width:100%; }
        .post { background:white; color:black; border-radius:10px; padding:15px; margin-bottom:20px; }
        .post img { width:100%; max-height:400px; object-fit:cover; border-radius:10px; }
        .composer { background:white; color:black; padding:15px; border-radius:10px; margin-bottom:20px; }
        .like-comment { margin-top:10px; border-top:1px solid #eee; padding-top:10px; }
        .like-comment p { margin:5px 0; }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Signup Users</h2>
        <ul>
            <% for(String user : usersList) { %>
                <li onclick="window.location='userProfile.jsp?user=<%= user %>'">@<%= user %></li>
            <% } %>
        </ul>
    </div>

    <!-- Main Content -->
    <div class="main">
        <header>
            <div class="logo">🎨 ArtGallery</div>
            <nav>
                <a href="dashboard.jsp">Home</a>
                <a href="profile.jsp">Profile</a>
                <a href="setting.jsp">Settings</a>
            </nav>
        </header>

        <div class="container">

            <!-- Upload Post Form -->
            <div class="composer">
                <h3>Create New Post</h3>
                <form action="uploadpost" method="post" enctype="multipart/form-data">
                    <input type="text" name="title" placeholder="Post title" required><br><br>
                    <textarea name="description" placeholder="Say something..." rows="4" style="width:100%;"></textarea><br><br>
                    <input type="file" name="image" accept="image/*" required><br><br>
                    <button type="submit">Upload</button>
                </form>
            </div>

            <!-- All Posts Feed -->
            <%
                String sql = "SELECT p.postId, p.username, p.title, p.content, p.imageUrl, p.date, p.time, " +
                             "u.firstName, u.lastName " +
                             "FROM posts p LEFT JOIN user u ON u.username = p.username " +
                             "ORDER BY p.date DESC, p.time DESC";

                try (Connection con = DBConnection.getConnection();
                     PreparedStatement ps = con.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {
                        int postId = rs.getInt("postId");
                        String uname = rs.getString("username");
                        String title = rs.getString("title");
                        String content = rs.getString("content");
                        String img = rs.getString("imageUrl");
                        java.sql.Date d = rs.getDate("date");
                        java.sql.Time t = rs.getTime("time");
                        String when = "";
                        if (d != null && t != null) {
                            LocalDateTime ldt = LocalDateTime.of(d.toLocalDate(), t.toLocalTime());
                            when = ldt.format(DateTimeFormatter.ofPattern("MMM d, yyyy • h:mm a"));
                        }
            %>

            <div class="post">
                <b>@<%= uname %></b> <small><%= when %></small>
                <h3><%= title %></h3>
                <p><%= content %></p>

                <% if (img != null && !img.trim().isEmpty()) { %>
                    <img src="image?name=<%= img %>" alt="post image">
                <% } %>

                <div class="like-comment">
                    <form action="LikeServlet" method="post" style="display:inline;">
                        <input type="hidden" name="postId" value="<%= postId %>">
                        <button type="submit">👍 Like</button>
                    </form>

                    <form action="CommentServlet" method="post" style="display:inline; margin-left:10px;">
                        <input type="hidden" name="postId" value="<%= postId %>">
                        <input type="text" name="body" placeholder="Write a comment..." required>
                        <button type="submit">💬 Comment</button>
                    </form>

                    <%
                        try (PreparedStatement psLikes = con.prepareStatement("SELECT COUNT(*) FROM likes WHERE postId=?")) {
                            psLikes.setInt(1, postId);
                            try (ResultSet rsLikes = psLikes.executeQuery()) {
                                int likeCount = 0;
                                if (rsLikes.next()) likeCount = rsLikes.getInt(1);
                    %>
                                <p><%= likeCount %> Likes</p>
                    <%
                            }
                        }
                    %>

                    <%
                        try (PreparedStatement psComments = con.prepareStatement(
                                "SELECT username, body, createdAt FROM comments WHERE postId=? ORDER BY createdAt DESC")) {
                            psComments.setInt(1, postId);
                            try (ResultSet rsComments = psComments.executeQuery()) {
                                while (rsComments.next()) {
                    %>
                                    <p><b>@<%= rsComments.getString("username") %></b>: <%= rsComments.getString("body") %></p>
                    <%
                                }
                            }
                        }
                    %>
                </div>
            </div>

            <%
                    }
                } catch(Exception e) {
                    out.println("<p style='color:red;'>Error fetching posts: " + e.getMessage() + "</p>");
                }
            %>

        </div>
    </div>
</body>
</html>
