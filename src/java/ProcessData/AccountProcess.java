package ProcessData;
import ConnectionData.CONNECTIONSQLSERVER;
import SCHEMA.TAIKHOAN;
import java.sql.ResultSet;

public class AccountProcess {
    private CONNECTIONSQLSERVER cnn = new CONNECTIONSQLSERVER();

    public TAIKHOAN checkLogin(String user, String pass) {
        String sql = "SELECT * FROM TAIKHOAN WHERE Username = '" + user + "' AND Password = '" + pass + "'";
        try {
            ResultSet rs = cnn.GetResultSetSQL(sql);
            if (rs != null && rs.next()) {
                TAIKHOAN tk = new TAIKHOAN();
                tk.setUsername(rs.getString("Username"));
                tk.setFullName(rs.getString("FullName"));
                tk.setRole(rs.getString("Role"));
                return tk;
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }
    // Hàm thêm tài khoản mới (Mặc định Role là 'NguoiThue')
    public int InsertAccount(String user, String pass, String fullName) {
        String sql = "INSERT INTO TAIKHOAN (Username, Password, FullName, Role) VALUES ('" 
                     + user + "', '" + pass + "', N'" + fullName + "', 'NguoiThue')";
        return cnn.ExecuteUpdateSQL(sql);
    }
}