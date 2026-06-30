<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Invalidate the current session
    if (session != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Logout - Art Gallery</title>
  <style>
    * { margin:0; padding:0; box-sizing:border-box; font-family:Arial, Helvetica, sans-serif; }
    body {
      background:#115A77;
      color:white;
      display:flex;
      flex-direction:column;
      justify-content:center;
      align-items:center;
      height:100vh;
      text-align:center;
    }
    .logout-box {
      background:#144a70;
      padding:30px;
      border-radius:12px;
      box-shadow:0 4px 12px rgba(0,0,0,0.4);
      width:320px;
    }
    .logout-box h2 {
      color:#2fb3ff;
      margin-bottom:15px;
    }
    .logout-box p {
      margin-bottom:20px;
      color:#ccc;
    }
    .logout-box a {
      display:inline-block;
      padding:10px 20px;
      background:#2fb3ff;
      color:#fff;
      border-radius:6px;
      text-decoration:none;
      font-weight:bold;
      transition:0.3s;
    }
    .logout-box a:hover {
      background:#1b8bcc;
    }
  </style>
</head>
<body>
  <div class="logout-box">
    <h2>Successfully Logged Out</h2>
    
    <a href="adminlogin.jsp"> Logout</a>
  </div>
</body>
</html>