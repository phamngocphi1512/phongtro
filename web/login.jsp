<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Đăng Nhập - Quản Lý Phòng Trọ</title>
    <a href="register.jsp">Chưa có tài khoản? Đăng ký ngay</a>
    <style>
        body { font-family: Arial, sans-serif; background-color: #2c3e50; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-box { background: #fff; padding: 40px; border-radius: 8px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); width: 350px; text-align: center; }
        .login-box h2 { margin-bottom: 20px; color: #333; }
        .textbox { margin-bottom: 20px; text-align: left; }
        .textbox input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; font-size: 16px; }
        .btn-login { width: 100%; background: #27ae60; border: none; padding: 12px; color: white; font-size: 16px; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-login:hover { background: #2ecc71; }
        .error-msg { color: #e74c3c; margin-bottom: 15px; font-weight: bold; }
    </style>
</head>
<body>
    <div class="login-box">
        <h2>HỆ THỐNG QUẢN LÝ</h2>
        <% 
            String error = (String) request.getAttribute("errorMessage");
            if (error != null) { 
        %>
            <div class="error-msg"><%= error %></div>
        <% } %>

        <form action="doLogin" method="post">
            <div class="textbox">
                <input type="text" name="txtUsername" placeholder="Tên đăng nhập" required>
            </div>
            <div class="textbox">
                <input type="password" name="txtPassword" placeholder="Mật khẩu" required>
            </div>
            <input type="submit" value="Đăng Nhập" class="btn-login">
        </form>
    </div>
</body>
</html>