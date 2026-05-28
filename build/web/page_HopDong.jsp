<%-- 
    Document   : page_HopDong
    Created on : Apr 17, 2026, 7:32:14 PM
    Author     : QUANG
--%>

<%@page import="SCHEMA.PHONGTRO"%>
<%@page import="ProcessData.PHONGTROS"%>
<%@page import="SCHEMA.KHACHTHUE"%>
<%@page import="ProcessData.KhachThueProcess"%>
<%@page import="SCHEMA.HOPDONG"%>
<%@page import="ProcessData.HopDongProcess"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Hợp Đồng</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f7f6; margin: 0; }
        .container { width: 95%; margin: 100px auto 20px auto; } /* Đã lùi xuống để không bị menu che */
        .box { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background: #27ae60; color: white; }
        input, select, textarea { width: 100%; padding: 8px; box-sizing: border-box; }
        .btn { background: #27ae60; color: white; border: none; padding: 10px 20px; cursor: pointer; font-weight: bold; width: 100%; border-radius: 4px; }
        .btn:hover { background: #219150; }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />

    <div class="container">
        <div class="box">
            <h3 style="color: #27ae60;">📝 Tạo Hợp Đồng Thuê Phòng Mới</h3>
            <form action="doHopDong" method="post">
                <table>
                    <tr>
                        <td>Mã Hợp Đồng:</td>
                        <td><input type="number" name="txtMaHD" placeholder="Nhập mã số hợp đồng" required></td>
                        <td>Tiền Đặt Cọc (VNĐ):</td>
                        <td><input type="number" name="txtTienCoc" placeholder="Ví dụ: 2000000" required></td>
                    </tr>
                    <tr>
                        <td>Chọn Phòng Trống:</td>
                        <td>
                            <select name="selPhong" required>
                                <option value="">-- Chọn phòng còn trống --</option>
                                <% 
                                    // SỬA TẠI ĐÂY: Chỉ lấy danh sách phòng trống
                                    PHONGTROS ptBus = new PHONGTROS();
                                    ArrayList<PHONGTRO> dsPhongTrong = ptBus.getListPhongTrong();
                                    
                                    if(dsPhongTrong.isEmpty()) {
                                %>
                                    <option value="">(Hết phòng trống)</option>
                                <% 
                                    } else {
                                        for(PHONGTRO p : dsPhongTrong) { 
                                %>
                                    <option value="<%= p.getMaPhong() %>">
                                        <%= p.getTenPhong() %> - Giá: <%= String.format("%,.0f", p.getGiaThue()) %> VNĐ
                                    </option>
                                <% 
                                        }
                                    } 
                                %>
                            </select>
                        </td>
                        <td>Khách Thuê:</td>
                        <td>
                            <select name="selKhach" required>
                                <option value="">-- Chọn khách hàng --</option>
                                <% for(KHACHTHUE k : new KhachThueProcess().getListKhach()) { %>
                                    <option value="<%= k.getMaKhach() %>"><%= k.getTenKhach() %> - <%= k.getSdt() %></option>
                                <% } %>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Ngày Bắt Đầu:</td><td><input type="date" name="txtNgayBD" required></td>
                        <td>Ngày Kết Thúc:</td><td><input type="date" name="txtNgayKT" required></td>
                    </tr>
                    <tr>
                        <td>Điều Khoản Ghi Chú:</td>
                        <td colspan="3">
                            <textarea name="txtDieuKhoan" rows="3" placeholder="Quy định riêng, tình trạng đồ đạc..."></textarea>
                        </td>
                    </tr>
                </table>
                <br>
                <input type="submit" value="XÁC NHẬN KÝ HỢP ĐỒNG" class="btn">
            </form>
        </div>

        <div class="box">
            <h3 style="color: #27ae60;">📋 Danh Sách Hợp Đồng Đang Hiệu Lực</h3>
            <table>
                <thead>
                    <tr>
                        <th>Mã HD</th>
                        <th>Phòng</th>
                        <th>Khách Thuê</th>
                        <th>Ngày Bắt Đầu</th>
                        <th>Ngày Kết Thúc</th>
                        <th>Tiền Cọc</th>
                        <th>Hành Động</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        HopDongProcess hdBus = new HopDongProcess();
                        ArrayList<HOPDONG> dsHD = hdBus.getListHopDong();
                        for(HOPDONG h : dsHD) {
                    %>
                    <tr>
                        <td>HD-<%= h.getMaHD() %></td>
                        <td><b>Phòng <%= h.getMaPhong() %></b></td>
                        <td>Mã Khách <%= h.getMaKhach() %></td>
                        <td><%= h.getNgayBatDau() %></td>
                        <td><%= h.getNgayKetThuc() %></td>
                        <td style="color: #e67e22; font-weight: bold;">
                            <%= String.format("%,.0f", h.getTienCoc()) %> VNĐ
                        </td>
                        <td>
                            <button style="background:#3498db; color:white; border:none; padding:6px 10px; cursor:pointer; border-radius:3px;">Chi tiết</button>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>