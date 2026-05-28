<%@page import="SCHEMA.TAIKHOAN"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    TAIKHOAN userNav = (TAIKHOAN) session.getAttribute("userLogin");
%>
<style>
    .fixed-nav {
        position: fixed;    /* Dính chặt vào màn hình */
        top: 0;             /* Sát mép trên */
        left: 0;
        width: 100%;        /* Trải dài hết chiều ngang */
        background: #2c3e50; 
        padding: 10px 20px; 
        display: flex; 
        justify-content: space-between; 
        align-items: center; 
        color: white; 
        z-index: 9999;      /* Luôn nằm trên các thành phần khác */
        box-shadow: 0 2px 10px rgba(0,0,0,0.3);
        box-sizing: border-box;
    }

    .nav-links a {
        color: white; 
        text-decoration: none; 
        margin-left: 15px; 
        padding: 8px 12px; 
        border-radius: 4px;
        font-weight: bold;
        transition: 0.3s;
    }

    .nav-links a:hover {
        background: rgba(255,255,255,0.1);
    }

    /* CSS cho các nút màu giống ảnh bạn gửi */
    .btn-nav-blue { background: #4a90e2; }
    .btn-nav-purple { background: #9b51e0; }
    .btn-nav-yellow { background: #f2c94c; color: black !important; }
    .btn-logout { background: #e67e22; }
</style>

<div class="fixed-nav">
    <div class="nav-brand">
        <b style="font-size: 20px;">🏠 QL PHÒNG TRỌ</b>
        <span class="nav-links" style="margin-left: 20px;">
            <a href="dashboard.jsp">Tổng quan</a>
            <a href="page_QuanLyPhong.jsp" class="btn-nav-blue">🏠 Quản lý Phòng</a>
            <a href="page_KhachThue.jsp" class="btn-nav-purple">👥 Quản lý Khách</a>
            
            <a href="page_HopDong.jsp" style="background: #27ae60;" class="nav-links">📝 Quản lý Hợp đồng</a>
            
            <a href="page_HoaDon.jsp" class="btn-nav-yellow">💰 Quản lý Hóa Đơn</a>
        </span>
    </div>
    
    <div>
        <span style="font-size: 14px;">Xin chào, <%= (userNav != null) ? userNav.getFullName() : "Admin" %></span>
        <a href="doLogout" class="btn-logout" style="color: white; text-decoration: none; padding: 8px 15px; border-radius: 4px; margin-left: 10px; font-weight: bold;">Đăng Xuất</a>
    </div>
</div>

<div style="height: 70px;"></div>