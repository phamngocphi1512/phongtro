package ProcessData;
import ConnectionData.CONNECTIONSQLSERVER;
import SCHEMA.HOADON;
import java.sql.ResultSet;
import java.util.ArrayList;

public class HoaDonProcess {
    private CONNECTIONSQLSERVER cnn;

    public HoaDonProcess() {
        cnn = new CONNECTIONSQLSERVER();
    }

    // Lấy danh sách toàn bộ hóa đơn (Sắp xếp mới nhất lên đầu)
    public ArrayList<HOADON> getListHoaDon() {
        ArrayList<HOADON> list = new ArrayList<>();
        String sql = "SELECT * FROM HOADON ORDER BY Nam DESC, Thang DESC, MaHD DESC";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            while (rs != null && rs.next()) {
                HOADON hd = new HOADON();
                hd.setMaHD(rs.getInt("MaHD"));
                hd.setMaPhong(rs.getInt("MaPhong"));
                hd.setThang(rs.getInt("Thang"));
                hd.setNam(rs.getInt("Nam"));
                hd.setTienDien(rs.getDouble("TienDien"));
                hd.setTienNuoc(rs.getDouble("TienNuoc"));
                hd.setTienPhong(rs.getDouble("TienPhong"));
                hd.setTongTien(rs.getDouble("TongTien")); // Cột này SQL tự cộng
                hd.setTrangThai(rs.getBoolean("TrangThai"));
                list.add(hd);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Thêm hóa đơn mới (Trạng thái mặc định là 0 - Chưa thu)
    public int InsertHoaDon(int maPhong, int thang, int nam, double tienDien, double tienNuoc, double tienPhong) {
        String sql = "INSERT INTO HOADON (MaPhong, Thang, Nam, TienDien, TienNuoc, TienPhong, TrangThai) " +
                     "VALUES (" + maPhong + ", " + thang + ", " + nam + ", " + tienDien + ", " + tienNuoc + ", " + tienPhong + ", 0)";
        return cnn.ExecuteUpdateSQL(sql);
    }

    // Đánh dấu hóa đơn đã thu tiền
    public int ThanhToanHoaDon(int maHD) {
        String sql = "UPDATE HOADON SET TrangThai = 1 WHERE MaHD = " + maHD;
        return cnn.ExecuteUpdateSQL(sql);
    }
}