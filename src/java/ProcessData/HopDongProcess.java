package ProcessData;
import ConnectionData.CONNECTIONSQLSERVER;
import SCHEMA.HOPDONG;
import java.sql.ResultSet;
import java.util.ArrayList;

public class HopDongProcess {
    private CONNECTIONSQLSERVER cnn = new CONNECTIONSQLSERVER();

    public ArrayList<HOPDONG> getListHopDong() {
        ArrayList<HOPDONG> list = new ArrayList<>();
        String sql = "SELECT * FROM HOPDONG";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            while (rs != null && rs.next()) {
                HOPDONG hd = new HOPDONG();
                hd.setMaHD(rs.getInt("MaHD"));
                hd.setMaPhong(rs.getInt("MaPhong"));
                hd.setMaKhach(rs.getInt("MaKhach"));
                hd.setNgayBatDau(rs.getString("NgayBatDau"));
                hd.setNgayKetThuc(rs.getString("NgayKetThuc"));
                hd.setTienCoc(rs.getDouble("TienCoc"));
                hd.setDieuKhoan(rs.getString("DieuKhoan"));
                list.add(hd);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public int InsertHopDong(int ma, int phong, int khach, String batdau, String ketthuc, double coc, String dk) {
        // 1. Lệnh thêm hợp đồng mới
        String sqlInsert = "INSERT INTO HOPDONG VALUES (" + ma + ", " + phong + ", " + khach + ", '" 
                      + batdau + "', '" + ketthuc + "', " + coc + ", N'" + dk + "')";

        // 2. Lệnh CẬP NHẬT trạng thái phòng thành 'Đang thuê' (TrangThai = 1)
        String sqlUpdatePhong = "UPDATE PHONGTRO SET TrangThai = 1 WHERE MaPhong = " + phong;

        // Thực thi cả hai
        cnn.ExecuteUpdateSQL(sqlUpdatePhong); 
        return cnn.ExecuteUpdateSQL(sqlInsert);
    }
}