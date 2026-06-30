<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ArtGallery Admin Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #144a70;
            color: white;
        }

        /* Header */
        .navbar {
            background: #115A77;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar h1 {
            margin: 0;
            font-size: 22px;
            color: #4da8ff;
        }

        .navbar a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
            font-weight: bold;
        }

        .navbar a:hover {
            text-decoration: underline;
        }

        /* Layout */
        .container {
            display: flex;
            padding: 20px;
            gap: 20px;
        }

        /* Navigation Sidebar */
        .nav-box {
            width: 300px;
            min-height: 400px;
            background: #0e3a57;
            border-radius: 8px;
            padding: 20px;
            flex-shrink: 0;
        }

        .nav-box h2 {
            font-size: 20px;
            margin-bottom: 15px;
            color: #4da8ff;
        }

        .nav-box a {
            display: block;
            color: white;
            margin: 12px 0;
            text-decoration: none;
            font-size: 16px;
        }

        .nav-box a:hover {
            color: #4da8ff;
        }

        /* Post Area (Expands) */
        .post-area {
            flex: 1;
            background: #0e3a57;
            border-radius: 8px;
            padding: 20px;
        }

        .post {
            background: #144a70;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .post img {
            width: 100%;
            height: 300px;
            border-radius: 6px;
            object-fit: cover;
        }

        .post h3 {
            margin: 10px 0 5px;
        }

        .post p {
            margin: 0;
            font-size: 14px;
        }

        .like-btn {
            margin: 10px 0;
            background: #4da8ff;
            border: none;
            padding: 8px 12px;
            color: white;
            font-weight: bold;
            border-radius: 4px;
            cursor: pointer;
        }

        .like-btn:hover {
            background: #1c7ed6;
        }

        .comment-box {
            width: 100%;
            padding: 6px;
            border-radius: 4px;
            border: none;
            margin-top: 5px;
        }

    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <h1>🎨 ArtGallery Admin</h1>
        <div>
            <a href="userview.jsp">User View</a>
        
            <a href="adminlogout.jsp">Logout</a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container">
        <!-- Navigation Box -->
        <div class="nav-box">
            <h2>Admin Navigation</h2>
            <a href="manageusers.jsp">Manage Users</a>
            <a href="manageposts.jsp">Manage Posts</a>
            <a href="managecomments.jsp">Manage Comments</a>
            <a href="managelikes.jsp">Manage Likes</a>
        </div>

        <!-- Post Area (Expands full space) -->
        <div class="post-area">
            <div class="post">
                <img src="art1.jpg" alt="Artwork 1">
                <h3>Sunset Dreams</h3>
                <p>by Alice</p>
                <button class="like-btn">👍 Like</button>
                <input type="text" class="comment-box" placeholder="Write a comment...">
            </div>

            <div class="post">
                <img src="art2.jpg" alt="Artwork 2">
                <h3>Ocean Breeze</h3>
                <p>by John</p>
                <button class="like-btn">👍 Like</button>
                <input type="text" class="comment-box" placeholder="Write a comment...">
            </div>
        </div>
    </div>
</body>
</html>
