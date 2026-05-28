<%@page import="java.util.ArrayList"%>
<%@page import="SCHEMA.PHONGTRO"%>
<%@page import="ProcessData.PHONGTROS"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quản Lý Phòng Trọ - Đồ Án Cuối Kỳ</title>
        <style>
            body { font-family: Arial, sans-serif; background-color: #f4f7f6; color: #333; }
            .container { width: 80%; margin: auto; padding: 20px; }
            h2 { color: #2c3e50; text-align: center; }
            .form-box, .table-box { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); margin-bottom: 20px; }
            table { width: 100%; border-collapse: collapse; margin-top: 15px; }
            th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
            th { background-color: #3498db; color: white; }
            input[type="text"], select { width: calc(100% - 20px); padding: 8px; margin: 5px 0; border: 1px solid #ccc; border-radius: 4px; }
            .btn-submit { background-color: #27ae60; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
            .btn-submit:hover { background-color: #2ecc71; }
            .btn-delete { background-color: #e74c3c; color: white; text-decoration: none; padding: 6px 12px; border-radius: 4px; font-size: 14px; border: none; cursor: pointer; }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>HỆ THỐNG QUẢN LÝ PHÒNG TRỌ</h2>
            
            <div class="form-box">
                <h3>Thêm Phòng Mới</h3>
                <form action="doQuanLyPhong" method="post">
                    <table>
                        <tr>
                            <td>Mã Phòng:</td>
                            <td><input type="text" name="txtMaPhong" required></td>
                            <td>Tên Phòng:</td>
                            <td><input type="text" name="txtTenPhong" required></td>
                        </tr>
                        <tr>
                            <td>Giá Thuê (VNĐ):</td>
                            <td><input type="text" name="txtGiaThue" required></td>
                            <td>Loại Phòng:</td>
                            <td>
                                <select name="selMaLoai">
                                    <option value="1">Phòng Đơn</option>
                                    <option value="2">Phòng Đôi</option>
                                    <option value="3">Phòng VIP</option>
                                </select>
                            </td>
                        </tr>
                        <tr>
                            <td>Trạng Thái:</td>
                            <td colspan="3">
                                <input type="checkbox" name="ckbTrangThai" value="ON"> Đang có khách thuê
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4" style="text-align: center;">
                                <input type="hidden" name="action" value="insert">
                                <input type="submit" value="Thêm Phòng" class="btn-submit">
                            </td>
                        </tr>
                    </table>
                </form>
            </div>

            <div class="table-box">
                <h3>Danh Sách Phòng</h3>
                <table>
                    <tr>
                        <th>Mã Phòng</th>
                        <th>Tên Phòng</th>
                        <th>Giá Thuê</th>
                        <th>Mã Loại</th>
                        <th>Trạng Thái</th>
                        <th>Hành Động</th>
                    </tr>
                    <%
                        PHONGTROS ptProcess = new PHONGTROS();
                        ArrayList<PHONGTRO> dsPhong = ptProcess.getListPhong();
                        for (PHONGTRO pt : dsPhong) {
                    %>
                    <tr>
                        <td><%= pt.getMaPhong() %></td>
                        <td><%= pt.getTenPhong() %></td>
                        <td><%= String.format("%,.0f VNĐ", pt.getGiaThue()) %></td>
                        <td><%= pt.getMaLoai() %></td>
                        <td style="color: <%= pt.isTrangThai() ? "red" : "green" %>; font-weight: bold;">
                            <%= pt.isTrangThai() ? "Đang thuê" : "Trống" %>
                        </td>
                        <td>
                            <form action="doQuanLyPhong" method="post" style="display:inline;">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="txtMaPhong" value="<%= pt.getMaPhong() %>">
                                <button type="submit" class="btn-delete" onclick="return confirm('Bạn có chắc chắn xóa phòng này không?');">Xóa</button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                </table>
            </div>
        </div>
    </body>
    <jsp:include page="navbar.jsp" />
</html>