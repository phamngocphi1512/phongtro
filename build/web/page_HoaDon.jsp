<%@page import="SCHEMA.TAIKHOAN"%>
<%@page import="SCHEMA.PHONGTRO"%>
<%@page import="ProcessData.PHONGTROS"%>
<%@page import="SCHEMA.HOADON"%>
<%@page import="ProcessData.HoaDonProcess"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // BẢO MẬT: Phải đăng nhập mới được vào
    if (session.getAttribute("userLogin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Quản Lý Hóa Đơn - Đồ Án Cuối Kỳ</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f7f6; color: #333; }
        .container { width: 90%; margin: auto; padding: 20px; }
        .box { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background-color: #f39c12; color: white; }
        input[type="number"], select { width: 90%; padding: 8px; margin: 5px 0; border: 1px solid #ccc; border-radius: 4px; }
        .btn-submit { background-color: #27ae60; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; }
        .btn-pay { background-color: #3498db; color: white; text-decoration: none; padding: 6px 12px; border-radius: 4px; border: none; cursor: pointer; }
        .badge-red { background: #e74c3c; color: white; padding: 5px 10px; border-radius: 12px; font-size: 12px; }
        .badge-green { background: #2ecc71; color: white; padding: 5px 10px; border-radius: 12px; font-size: 12px; }
    </style>
</head>
<body>
    <div class="container">
        <h2>QUẢN LÝ HÓA ĐƠN THÁNG</h2>
        <a href="dashboard.jsp" style="text-decoration: none; color: #3498db;">⬅ Quay lại Dashboard</a>
        
        <div class="box" style="margin-top: 15px;">
            <h3>Lập Hóa Đơn Mới</h3>
            <form action="doHoaDon" method="post">
                <table>
                    <tr>
                        <td>Chọn Phòng:</td>
                        <td>
                            <select name="selMaPhong" required>
                                <%
                                    PHONGTROS ptProcess = new PHONGTROS();
                                    ArrayList<PHONGTRO> dsPhong = ptProcess.getListPhong();
                                    for(PHONGTRO pt : dsPhong) {
                                %>
                                <option value="<%= pt.getMaPhong() %>"><%= pt.getTenPhong() %> - Giá: <%= pt.getGiaThue() %></option>
                                <% } %>
                            </select>
                        </td>
                        <td>Kỳ thanh toán:</td>
                        <td>
                            <input type="number" name="txtThang" placeholder="Tháng (1-12)" min="1" max="12" required style="width: 40%;">
                            <input type="number" name="txtNam" placeholder="Năm" value="2026" required style="width: 40%;">
                        </td>
                    </tr>
                    <tr>
                        <td>Số Điện tiêu thụ:</td>
                        <td><input type="number" name="txtTienDien" placeholder="Nhập số chữ điện (kWh)" required></td>
                        <td>Số Nước tiêu thụ:</td>
                        <td><input type="number" name="txtTienNuoc" placeholder="Nhập số khối nước (m3)" required></td>
                    </tr>
                    <tr>
                        <td>Tiền Phòng (VNĐ):</td>
                        <td><input type="number" name="txtTienPhong" placeholder="Nhập lại giá phòng" required></td>
                        <td colspan="2" style="text-align: right;">
                            <input type="hidden" name="action" value="insert">
                            <input type="submit" value="Lưu Hóa Đơn" class="btn-submit">
                        </td>
                    </tr>
                </table>
            </form>
        </div>

        <div class="box">
            <h3>Danh Sách Cần Thu</h3>
            <table>
                <tr>
                    <th>Mã HĐ</th>
                    <th>Phòng</th>
                    <th>Tháng/Năm</th>
                    <th>Tiền Điện</th>
                    <th>Tiền Nước</th>
                    <th>Tiền Phòng</th>
                    <th>Tổng Tiền</th>
                    <th>Trạng Thái</th>
                    <th>Hành Động</th>
                </tr>
                <%
                    HoaDonProcess hdProcess = new HoaDonProcess();
                    ArrayList<HOADON> dsHoaDon = hdProcess.getListHoaDon();
                    for(HOADON hd : dsHoaDon) {
                %>
                <tr>
                    <td>HD-<%= hd.getMaHD() %></td>
                    <td><b>Phòng <%= hd.getMaPhong() %></b></td>
                    <td><%= hd.getThang() %>/<%= hd.getNam() %></td>
                    <td><%= String.format("%,.0f", hd.getTienDien()) %></td>
                    <td><%= String.format("%,.0f", hd.getTienNuoc()) %></td>
                    <td><%= String.format("%,.0f", hd.getTienPhong()) %></td>
                    <td style="color: #c0392b; font-weight: bold;"><%= String.format("%,.0f VNĐ", hd.getTongTien()) %></td>
                    <td>
                        <% if(hd.isTrangThai()) { %>
                            <span class="badge-green">Đã thanh toán</span>
                        <% } else { %>
                            <span class="badge-red">Chưa thu</span>
                        <% } %>
                    </td>
                    <td>
                        <% if(!hd.isTrangThai()) { %>
                            <form action="doHoaDon" method="post" style="margin:0;">
                                <input type="hidden" name="action" value="pay">
                                <input type="hidden" name="txtMaHD" value="<%= hd.getMaHD() %>">
                                <button type="submit" class="btn-pay" onclick="return confirm('Xác nhận khách đã đóng tiền?');">Thu Tiền</button>
                            </form>
                        <% } else { %>
                            -
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
<jsp:include page="navbar.jsp" />
</html>