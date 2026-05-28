package ProcessData;
import ConnectionData.CONNECTIONSQLSERVER;
import SCHEMA.KHACHTHUE;
import java.sql.ResultSet;
import java.util.ArrayList;

public class KhachThueProcess {
    private CONNECTIONSQLSERVER cnn = new CONNECTIONSQLSERVER();

    public ArrayList<KHACHTHUE> getListKhach() {
        ArrayList<KHACHTHUE> list = new ArrayList<>();
        String sql = "SELECT * FROM KHACHTHUE";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            while (rs != null && rs.next()) {
                KHACHTHUE kt = new KHACHTHUE();
                kt.setMaKhach(rs.getInt("MaKhach"));
                kt.setTenKhach(rs.getString("TenKhach"));
                kt.setSdt(rs.getString("SDT"));
                kt.setCccd(rs.getString("CCCD"));
                kt.setQueQuan(rs.getString("QueQuan"));
                list.add(kt);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    public int InsertKhach(int maKhach, String tenKhach, String sdt, String cccd, String queQuan) {
        String sql = "INSERT INTO KHACHTHUE VALUES (" + maKhach + ", N'" + tenKhach + "', '" + sdt + "', '" + cccd + "', N'" + queQuan + "')";
        return cnn.ExecuteUpdateSQL(sql);
    }
    
    public int DeleteKhach(int maKhach) {
        String sql = "DELETE FROM KHACHTHUE WHERE MaKhach = " + maKhach;
        return cnn.ExecuteUpdateSQL(sql);
    }
}