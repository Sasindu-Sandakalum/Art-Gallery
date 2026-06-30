<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Settings - Art Gallery</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, Helvetica, sans-serif; }

    body {
      background:#0e2b47;
      color:white;
      display:flex;
      flex-direction:column;
      min-height:100vh;
    }

    header {
      background:#144a70;
      padding:10px 20px;
      display:flex;
      justify-content:space-between;
      align-items:center;
      box-shadow:0 4px 6px rgba(0,0,0,0.4);
      position:sticky;
      top:0;
      z-index:1000;
    }

    .logo { font-size:24px; font-weight:bold; color:#2fb3ff; }

    .nav-icons a {
      margin-left:15px;
      color:white;
      text-decoration:none;
      font-size:16px;
      transition:0.3s;
    }
    .nav-icons a:hover { color:#2fb3ff; }

    /* Settings layout */
    .settings-container {
      display:flex;
      flex:1;
      padding:40px;
      gap:30px;
    }

    .sidebar {
      width:220px;
      background:#0d314a;
      border-radius:10px;
      padding:20px;
      display:flex;
      flex-direction:column;
      gap:15px;
    }
    .sidebar button {
      background:none;
      border:none;
      color:white;
      padding:10px;
      text-align:left;
      font-size:16px;
      cursor:pointer;
      border-radius:6px;
      transition:0.2s;
    }
    .sidebar button:hover, .sidebar button.active {
      background:#2fb3ff;
      color:#0d314a;
    }

    .content {
      flex:1;
      background:#144a70;
      border-radius:12px;
      padding:30px;
      box-shadow:0 4px 12px rgba(0,0,0,0.4);
    }

    .content h2 {
      color:#2fb3ff;
      margin-bottom:20px;
      text-align:center;
    }

    label {
      display:block;
      margin-bottom:6px;
      font-weight:bold;
      font-size:14px;
    }

    input, select {
      width:100%;
      padding:10px;
      margin-bottom:15px;
      border-radius:6px;
      border:1px solid #ccc;
      font-size:14px;
    }

    input:focus, select:focus {
      border-color:#2fb3ff;
      outline:none;
    }

    button.submit-btn {
      width:100%;
      padding:12px;
      background:#2fb3ff;
      border:none;
      color:white;
      font-size:16px;
      border-radius:6px;
      cursor:pointer;
      transition:0.3s;
    }
    button.submit-btn:hover { background:#1b8bcc; }

    footer {
      background:#144a70;
      text-align:center;
      padding:15px;
      font-size:14px;
      color:#ccc;
      margin-top:auto;
    }
  </style>
</head>
<body>
  <!-- Header -->
  <header>
    <div class="logo">🎨 ArtGallery</div>
    <div class="nav-icons">
      <a href="home.jsp">Home</a>
      <a href="settings.jsp">Settings</a>
      <a href="artists.jsp">Artists</a>
      <a href="logout.jsp">Logout</a>
    </div>
  </header>

  <!-- Settings Page -->
  <div class="settings-container">
    <!-- Sidebar Menu -->
    <div class="sidebar">
      <button class="active" onclick="showSection('userSettings')">User Settings</button>
      <button onclick="showSection('changePassword')">Change Password</button>
      <button onclick="window.location.href='logout.jsp'">Logout</button>
    </div>

    <!-- Content -->
    <div class="content">
      <!-- User Settings -->
      <div id="userSettings">
        <h2>User Settings</h2>
        <form action="updateSettings" method="post">
          <label for="username">Username</label>
          <input type="text" id="username" name="username" value="YourName" required>

          <label for="email">Email</label>
          <input type="email" id="email" name="email" value="you@example.com" required>

          <label for="theme">Theme</label>
          <select id="theme" name="theme">
            <option value="dark" selected>Dark</option>
            <option value="light">Light</option>
          </select>

          <button type="submit" class="submit-btn">Save Changes</button>
        </form>
      </div>

      <!-- Change Password -->
      <div id="changePassword" style="display:none;">
        <h2>Change Password</h2>
        <form action="changePassword" method="post">
          <label for="currentPassword">Current Password</label>
          <input type="password" id="currentPassword" name="currentPassword" required>

          <label for="newPassword">New Password</label>
          <input type="password" id="newPassword" name="newPassword" required>

          <label for="confirmPassword">Confirm New Password</label>
          <input type="password" id="confirmPassword" name="confirmPassword" required>

          <button type="submit" class="submit-btn">Update Password</button>
        </form>
      </div>
    </div>
  </div>

  <footer>
    &copy; <%= java.time.Year.now() %> ArtGallery. All Rights Reserved.
  </footer>

  <script>
    function showSection(sectionId) {
      // Hide all sections
      document.getElementById('userSettings').style.display = 'none';
      document.getElementById('changePassword').style.display = 'none';

      // Remove active from all buttons
      document.querySelectorAll('.sidebar button').forEach(btn => btn.classList.remove('active'));

      // Show selected section
      document.getElementById(sectionId).style.display = 'block';
      // Set button active
      event.currentTarget.classList.add('active');
    }
  </script>
</body>
</html>
