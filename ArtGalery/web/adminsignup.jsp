<%-- 
    Document   : adminsignup
    Created on : Aug 24, 2025, 2:45:00 PM
    Author     : lakmi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Signup Page</title>
  <style>
    /* Reset */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, sans-serif;
    }

    /* Background */
    body {
      background: #115A77;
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
      max-width: 1000px;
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
    }

    .welcome-section p {
      font-size: 14px;
      color: #ccc;
      line-height: 1.5;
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
    }

    form {
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    .row {
      display: flex;
      gap: 15px;
    }

    .row input,
    .row select {
      flex: 1;
      padding: 10px;
      border-radius: 6px;
      border: none;
      outline: none;
      font-size: 14px;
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
    }

    button:hover {
      background: #1a8ccc;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .container {
        flex-direction: column;
        text-align: center;
      }
      .row {
        flex-direction: column;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    
    <!-- Left Welcome Section -->
    <div class="welcome-section">
      <div class="icon">&#128100;</div>
      <h1>Welcome Art Gallery</h1>
      <p>Some people are artists.some,themselves are art</p>
    </div>

    <!-- Right Signup Form -->
    <div class="form-section">
      <h2>Create An Account Admin</h2>
      <form action="userReg" method="post">
        <div class="row">
            <input type="text" placeholder="First Name" name="fName" required>
            <input type="text" placeholder="Last Name" name="lName" required>
        </div>
        <div class="row">
            <input type="email" placeholder="Email" name="uEmail" required>
            <input type="date" label="Birthday" name="dob" required>
        </div>
        <div class="row">
            <select name="gender" required>
            <option value="" disabled selected>Gender</option>
            <option>Male</option>
            <option>Female</option>
            <option>Other</option>
          </select>
            <input type="tel" placeholder="Contact Number" name="cntctNo" required>
        </div>
        <div class="row">
            <input type="text" placeholder="Username" name="username" required>
            <input type="password" placeholder="Password" name="psswd" required>
         
        </div>
        <label class="checkbox">
          <input type="checkbox" required> I agree to the Terms & Conditions
        </label>
        <button type="submit">Create Account</button>
      </form>
    </div>

  </div>
</body>
</html>
