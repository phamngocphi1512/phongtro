package ProcessData;

import SCHEMA.PHONGTRO;
import ConnectionData.CONNECTIONSQLSERVER;
import java.sql.ResultSet;
import java.util.ArrayList;

/**
 * @author Trương Văn Quang
 */
public class PHONGTROS { 
    private CONNECTIONSQLSERVER cnn; 

    public PHONGTROS() {
        cnn = new CONNECTIONSQLSERVER();
    }

    // 1. Lấy danh sách toàn bộ phòng trọ
    public ArrayList<PHONGTRO> getListPhong() {
        ArrayList<PHONGTRO> list = new ArrayList<>();
        String sql = "SELECT * FROM PHONGTRO";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql); 
            while (rs != null && rs.next()) {
                PHONGTRO pt = new PHONGTRO();
                pt.setMaPhong(rs.getInt("MaPhong"));
                pt.setTenPhong(rs.getString("TenPhong"));
                pt.setGiaThue(rs.getDouble("GiaThue"));
                pt.setMaLoai(rs.getInt("MaLoai"));
                pt.setTrangThai(rs.getBoolean("TrangThai"));
                list.add(pt);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2. Thêm phòng trọ mới
    public int InsertPhong(int MaPhong, String TenPhong, double GiaThue, int MaLoai, boolean TrangThai) {
        int trangThaiBit = TrangThai ? 1 : 0;
        String sql = "INSERT INTO PHONGTRO(MaPhong, TenPhong, GiaThue, MaLoai, TrangThai) VALUES (" 
                + MaPhong + ", N'" + TenPhong + "', " + GiaThue + ", " + MaLoai + ", " + trangThaiBit + ")";
        return cnn.ExecuteUpdateSQL(sql); 
    }

    // 3. Xóa phòng trọ theo Mã
    public int DeletePhong(int MaPhong) { 
        String sql = "DELETE FROM PHONGTRO WHERE MaPhong = " + MaPhong;
        return cnn.ExecuteUpdateSQL(sql);
    }

    // 4. Cập nhật thông tin phòng trọ
    public int UpdatePhong(int MaPhong, String TenPhong, double GiaThue, int MaLoai, boolean TrangThai) {
        int trangThaiBit = TrangThai ? 1 : 0;
        String sql = "UPDATE PHONGTRO SET TenPhong = N'" + TenPhong + "', GiaThue = " + GiaThue + 
                     ", MaLoai = " + MaLoai + ", TrangThai = " + trangThaiBit + 
                     " WHERE MaPhong = " + MaPhong;
        return cnn.ExecuteUpdateSQL(sql);
    }   

    // --- CÁC HÀM THỐNG KÊ ---

    // Hàm đếm tổng số phòng
    public int countTongPhong() {
        int count = 0;
        String sql = "SELECT COUNT(*) AS Tong FROM PHONGTRO";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            if (rs != null && rs.next()) {
                count = rs.getInt("Tong");
            }
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // Hàm đếm số phòng trống (TrangThai = 0)
    public int countPhongTrong() {
        int count = 0;
        String sql = "SELECT COUNT(*) AS Tong FROM PHONGTRO WHERE TrangThai = 0";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            if (rs != null && rs.next()) {
                count = rs.getInt("Tong");
            }
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }

    // Hàm đếm số phòng đã thuê (TrangThai = 1)
    public int countPhongDaThue() {
        int count = 0;
        String sql = "SELECT COUNT(*) AS Tong FROM PHONGTRO WHERE TrangThai = 1";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            if (rs != null && rs.next()) {
                count = rs.getInt("Tong");
            }
        } catch (Exception e) { e.printStackTrace(); }
        return count;
    }
    // Hàm lấy danh sách CHỈ CÁC PHÒNG ĐANG TRỐNG
    public ArrayList<PHONGTRO> getListPhongTrong() {
        ArrayList<PHONGTRO> list = new ArrayList<>();
        // Câu lệnh SQL thêm điều kiện WHERE TrangThai = 0
        String sql = "SELECT * FROM PHONGTRO WHERE TrangThai = 0";
        try {
            java.sql.ResultSet rs = cnn.GetResultSetSQL(sql);
            while (rs != null && rs.next()) {
                PHONGTRO pt = new PHONGTRO();
                pt.setMaPhong(rs.getInt("MaPhong"));
                pt.setTenPhong(rs.getString("TenPhong"));
                pt.setGiaThue(rs.getDouble("GiaThue"));
                pt.setMaLoai(rs.getInt("MaLoai"));
                pt.setTrangThai(rs.getBoolean("TrangThai"));
                list.add(pt);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}