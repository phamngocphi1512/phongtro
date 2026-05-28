<%-- 
    Document   : page_KhachThue
    Created on : Apr 17, 2026, 4:51:34 PM
    Author     : QUANG
--%>

<%@page import="SCHEMA.KHACHTHUE"%>
<%@page import="ProcessData.KhachThueProcess"%>
<%@page import="java.util.ArrayList"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("userLogin") == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản Lý Khách Thuê</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f7f6; margin: 0; }
        .container { width: 90%; margin: auto; padding: 20px; }
        .box { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background-color: #9b59b6; color: white; }
        input[type="text"] { width: 90%; padding: 8px; margin: 5px 0; border: 1px solid #ccc; border-radius: 4px; }
        .btn-submit { background-color: #27ae60; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <jsp:include page="navbar.jsp" />
    <div class="container">
        <div class="box">
            <h3>Thêm Khách Mới</h3>
            <form action="doKhachThue" method="post">
                <table>
                    <tr>
                        <td>Mã Khách:</td><td><input type="text" name="txtMaKhach" required></td>
                        <td>Tên Khách:</td><td><input type="text" name="txtTenKhach" required></td>
                    </tr>
                    <tr>
                        <td>SĐT:</td><td><input type="text" name="txtSDT" required></td>
                        <td>CCCD:</td><td><input type="text" name="txtCCCD" required></td>
                    </tr>
                    <tr>
                        <td>Quê Quán:</td><td><input type="text" name="txtQueQuan"></td>
                        <td colspan="3"><input type="hidden" name="action" value="insert"><input type="submit" value="Thêm Khách" class="btn-submit"></td>
                    </tr>
                </table>
            </form>
        </div>

        <div class="box">
            <h3>Danh Sách Khách Thuê</h3>
            <table>
                <tr><th>Mã Khách</th><th>Tên Khách</th><th>Số Điện Thoại</th><th>CCCD</th><th>Quê Quán</th><th>Hành Động</th></tr>
                <%
                    KhachThueProcess ktProcess = new KhachThueProcess();
                    ArrayList<KHACHTHUE> list = ktProcess.getListKhach();
                    for(KHACHTHUE kt : list) {
                %>
                <tr>
                    <td><%= kt.getMaKhach() %></td><td><b><%= kt.getTenKhach() %></b></td>
                    <td><%= kt.getSdt() %></td><td><%= kt.getCccd() %></td><td><%= kt.getQueQuan() %></td>
                    <td>
                        <form action="doKhachThue" method="post">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="txtMaKhach" value="<%= kt.getMaKhach() %>">
                            <button type="submit" style="background:#e74c3c; color:white; border:none; padding:5px 10px; cursor:pointer;">Xóa</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</body>
</html>
