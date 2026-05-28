<%@page import="SCHEMA.TAIKHOAN"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Kiểm tra đăng nhập
    TAIKHOAN user = (TAIKHOAN) session.getAttribute("userLogin");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%
    // Khởi tạo lớp xử lý để lấy số liệu thực tế
    ProcessData.PHONGTROS ptCounter = new ProcessData.PHONGTROS();
    int tongSo = ptCounter.countTongPhong();
    int soTrong = ptCounter.countPhongTrong();
    int soDaThue = ptCounter.countPhongDaThue();
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Dashboard - Quản Lý Phòng Trọ</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            margin: 0; 
            padding: 20px; 
            background-color: #ecf0f1; 
        }
        
        /* Khung bao bọc toàn bộ trang giống ảnh 2 */
        .wrapper { 
            display: flex; 
            width: 100%; 
            max-width: 1200px; 
            margin: auto; 
            background: #fff; 
            border: 1px solid #bdc3c7;
            box-shadow: 0 0 10px rgba(0,0,0,0.1); 
        }

        /* --- CỘT TRÁI (MENU) --- */
        .left-menu { 
            width: 250px; 
            background: #fff; 
            border-right: 1px solid #bdc3c7; 
        }
        .menu-header { 
            background-color: #2980b9; 
            color: white; 
            padding: 15px; 
            font-weight: bold; 
            font-size: 16px; 
            text-align: left; 
            text-transform: uppercase;
        }
        .menu-item { 
            display: block; 
            padding: 12px 15px; 
            text-decoration: none; 
            color: #2c3e50; 
            border-bottom: 1px solid #ecf0f1; 
            font-weight: bold; 
            transition: 0.3s;
        }
        .menu-item:hover, .menu-item.active { 
            background-color: #ecf0f1; 
            color: #e74c3c; 
        }

        /* --- CỘT PHẢI (NỘI DUNG) --- */
        .right-content { 
            flex: 1; 
            padding: 20px; 
        }
        
        /* Phần trên cùng góc phải (Thông tin User giống form Login góc phải) */
        .top-right-bar { 
            text-align: right; 
            padding-bottom: 15px; 
            border-bottom: 1px solid #bdc3c7; 
            margin-bottom: 20px; 
        }
        .btn-logout { 
            background: #e74c3c; 
            color: white; 
            padding: 6px 12px; 
            text-decoration: none; 
            border-radius: 4px; 
            font-size: 14px; 
            margin-left: 10px; 
        }

        /* Tiêu đề nội dung */
        .content-title { 
            background-color: #2980b9; 
            color: white; 
            padding: 10px 15px; 
            font-weight: bold; 
            margin-bottom: 20px; 
        }

        /* Thẻ thống kê */
        .dashboard-cards { 
            display: flex; 
            gap: 20px; 
        }
        .card { 
            flex: 1; 
            padding: 20px; 
            border-radius: 4px; 
            color: white; 
            text-align: center; 
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="wrapper">
        <div class="left-menu">
            <div class="menu-header">MENU QUẢN LÝ</div>
            <a href="dashboard.jsp" class="menu-item active">▶ Tổng quan</a>
            <a href="page_QuanLyPhong.jsp" class="menu-item">Quản lý Phòng Trọ</a>
            <a href="page_KhachThue.jsp" class="menu-item">Quản lý Khách Thuê</a>
            <a href="page_HoaDon.jsp" class="menu-item">Quản lý Hóa Đơn</a>
        </div>

        <div class="right-content">
            <div class="top-right-bar">
                Tên đăng nhập: <b><%= user.getFullName() %></b>
                <a href="doLogout" class="btn-logout">Đăng Xuất</a>
            </div>

            <div class="content-title">
                 Tổng quan thống kê hệ thống
            </div>

            <div class="dashboard-cards">
                <div class="card" style="background: #3498db;">
                    <h3>Tổng số phòng</h3>
                    <p style="font-size: 28px; margin: 10px 0; font-weight: bold;"><%= tongSo %></p>
                </div>
            <div class="card" style="background: #e67e22;">
                <h3>Phòng trống</h3>
                <p style="font-size: 28px; margin: 10px 0; font-weight: bold;"><%= soTrong %></p>
            </div>
            <div class="card" style="background: #2ecc71;">
                <h3>Khách đang thuê</h3>
                <p style="font-size: 28px; margin: 10px 0; font-weight: bold;"><%= soDaThue %></p>
            </div>
        </div>
    </div>
</div>
</body>
</html>