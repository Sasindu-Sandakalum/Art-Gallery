<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Artists - Art Gallery</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, Helvetica, sans-serif;
    }

    body {
      background: #0e2b47;
      color: white;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* Header */
    header {
      background: #144a70;
      padding: 10px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
      box-shadow: 0 4px 6px rgba(0,0,0,0.4);
      position: sticky;
      top: 0;
      z-index: 1000;
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
      color: #2fb3ff;
    }

    .search-bar input {
      padding: 8px 12px;
      border-radius: 20px;
      border: none;
      outline: none;
      font-size: 14px;
      width: 220px;
    }

    .nav-icons a {
      margin-left: 15px;
      color: white;
      text-decoration: none;
      font-size: 16px;
      transition: 0.3s;
    }

    .nav-icons a:hover {
      color: #2fb3ff;
    }

    /* Page Container */
    .container {
      flex: 1;
      padding: 30px;
    }

    .container h2 {
      text-align: center;
      margin-bottom: 25px;
      font-size: 28px;
      color: #2fb3ff;
    }

    /* Artists Grid */
    .artists-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 20px;
    }

    .artist-card {
      background: #144a70;
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 4px 10px rgba(0,0,0,0.3);
      text-align: center;
      transition: 0.3s;
    }

    .artist-card:hover {
      transform: translateY(-5px);
    }

    .artist-card img {
      width: 100%;
      height: 200px;
      object-fit: cover;
    }

    .artist-info {
      padding: 15px;
    }

    .artist-info h3 {
      margin-bottom: 5px;
      font-size: 18px;
      color: #2fb3ff;
    }

    .artist-info p {
      font-size: 14px;
      color: #ccc;
      margin-bottom: 8px;
    }

    /* Footer */
    footer {
      background: #144a70;
      text-align: center;
      padding: 15px;
      font-size: 14px;
      color: #ccc;
    }
  </style>
</head>
<body>
  <!-- Header -->
  <header>
    <div class="logo">🎨 ArtGallery</div>
    <div class="search-bar">
      <input type="text" placeholder="Search artists...">
    </div>
    <div class="nav-icons">
      <a href="dashboard.jsp">Home</a>
      <a href="setting.jsp">Settings</a>
      <a href="artists.jsp">Artists</a>
      <a href="logout.jsp">Logout</a>
    </div>
  </header>

  <!-- Main Container -->
  <div class="container">
    <h2>Featured Artists</h2>
    <div class="artists-grid">
      <!-- Artist 1 -->
      <div class="artist-card">
        <img src="images/artist1.jpg" alt="Alice - Painter">
        <div class="artist-info">
          <h3>Alice</h3>
          <p>Painter</p>
          <p>Specializes in abstract landscapes filled with vibrant colors.</p>
        </div>
      </div>

      <!-- Artist 2 -->
      <div class="artist-card">
        <img src="images/artist2.jpg" alt="Bob - Photographer">
        <div class="artist-info">
          <h3>Bob</h3>
          <p>Photographer</p>
          <p>Captures urban life and dramatic natural scenes worldwide.</p>
        </div>
      </div>

      <!-- Artist 3 -->
      <div class="artist-card">
        <img src="images/artist3.jpg" alt="Clara - Digital Artist">
        <div class="artist-info">
          <h3>Clara</h3>
          <p>Digital Artist</p>
          <p>Creates futuristic art blending technology and imagination.</p>
        </div>
      </div>

      <!-- Artist 4 -->
      <div class="artist-card">
        <img src="images/artist4.jpg" alt="David - Sculptor">
        <div class="artist-info">
          <h3>David</h3>
          <p>Sculptor</p>
          <p>Known for large stone sculptures and modern installations.</p>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer>
    &copy; <%= java.time.Year.now() %> ArtGallery. All Rights Reserved.
  </footer>
</body>
</html>