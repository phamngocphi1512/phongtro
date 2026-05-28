<%-- 
    Document   : register
    Created on : Apr 17, 2026, 4:48:24 PM
    Author     : QUANG
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng Ký Tài Khoản</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #2c3e50; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .box { background: #fff; padding: 40px; border-radius: 8px; width: 350px; text-align: center; }
        input[type="text"], input[type="password"] { width: 100%; padding: 10px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn { width: 100%; background: #3498db; padding: 10px; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
    </style>
</head>
<body>
    <div class="box">
        <h2>ĐĂNG KÝ TÀI KHOẢN</h2>
        <form action="doRegister" method="post">
            <input type="text" name="txtUser" placeholder="Tên đăng nhập" required>
            <input type="password" name="txtPass" placeholder="Mật khẩu" required>
            <input type="text" name="txtFullName" placeholder="Họ và tên của bạn" required>
            <input type="submit" value="Đăng Ký Ngay" class="btn">
        </form>
        <p style="margin-top: 15px;"><a href="login.jsp" style="color: #2c3e50;">Đã có tài khoản? Đăng nhập</a></p>
    </div>
</body>
</html>
