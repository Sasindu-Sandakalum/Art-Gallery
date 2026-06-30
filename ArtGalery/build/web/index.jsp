<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Page</title>
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">
  <style>
    /* Reset */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    /* Background */
    body {
      background: #0e2b47;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    /* Main container */
    .container {
      display: flex;
      background: #0e2b47;
      color: white;
      max-width: 900px;
      width: 90%;
      box-shadow: 0 6px 12px rgba(0,0,0,0.5);
      border-radius: 10px;
      overflow: hidden;
    }

    /* Left Welcome Section */
    .welcome-section {
      flex: 1;
      padding: 50px 30px;
      text-align: center;
    }

    .welcome-section .icon {
      font-size: 80px;
      margin-bottom: 20px;
    }

    .welcome-section h1 {
      font-size: 36px;
      color: #2fb3ff;
      margin-bottom: 15px;
      font-weight: 600;
    }

    .welcome-section p {
      font-size: 15px;
      color: #ccc;
      line-height: 1.5;
      font-weight: 400;
    }

    /* Right Form Section */
    .form-section {
      flex: 1;
      background: #144a70;
      padding: 40px;
      border-left: 3px solid #0e2b47;
    }

    .form-section h2 {
      color: #2fb3ff;
      margin-bottom: 20px;
      font-weight: 600;
    }

    form {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    input {
      width: 100%;
      padding: 12px;
      border-radius: 6px;
      border: none;
      outline: none;
      font-size: 15px;
      font-weight: 400;
    }

    .checkbox {
      font-size: 14px;
      display: flex;
      align-items: center;
      gap: 8px;
      color: #ddd;
    }

    button {
      background: #2fb3ff;
      border: none;
      padding: 12px;
      border-radius: 6px;
      color: white;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
      font-weight: 500;
    }

    button:hover {
      background: #1a8ccc;
    }

    /* Signup link */
    p.signup-link {
      font-size: 14px;
      margin-top: 10px;
      font-weight: 400;
    }
    p.signup-link a {
      color: #2fb3ff;
      text-decoration: none;
      font-weight: 500;
    }
    p.signup-link a:hover {
      text-decoration: underline;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .container {
        flex-direction: column;
        text-align: center;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    
    <!-- Left Welcome Section -->
    <div class="welcome-section">
      <div class="icon">&#128100;</div>
      <h1>Welcome Back</h1>
      <p>Please login with your username and password to continue.</p>
    </div>

    <!-- Right Login Form -->
    <div class="form-section">
      <h2>Login</h2>
      <!--  Error message placeholder -->
    <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
    <% if (errorMessage != null) { %>
      <div style="color: red; margin-bottom: 10px;">
          <%= errorMessage %>
          <br>
          
      </div>
     <% } %>
      <form action="UserLogin" method="post">
          <input type="text" placeholder="Username" name="username" required>
          <input type="password" placeholder="Password" name="password" required>
        
        <button type="submit" name="action" value="Login">Login</button>
        <p class="signup-link">Don't have an account? <a href="signup.jsp">Sign Up</a></p>
      </form>
    </div>

  </div>
</body>
</html>