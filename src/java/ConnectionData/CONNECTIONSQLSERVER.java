package ConnectionData;
import java.sql.*;

public class CONNECTIONSQLSERVER implements ICONNECTIONDATA {
    private Connection cnn;
    private String url = "jdbc:sqlserver://localhost:1433;databaseName=dbQuanLyPhongTro;encrypt=false;integratedSecurity=false;";
    private String user = "sa";
    private String pass = "123456";

    @Override
    public void Open() {
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            cnn = DriverManager.getConnection(url, user, pass);
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }

    @Override
    public void Close() {
        try {
            if (cnn != null) cnn.close();
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
    }

    @Override
    public ResultSet GetResultSetSQL(String SQL) {
        ResultSet rs = null;
        try {
            this.Open();
            Statement stm = cnn.createStatement();
            rs = stm.executeQuery(SQL);
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return rs;
    }

    @Override
    public int ExecuteUpdateSQL(String SQL) {
        int k = 0;
        try {
            this.Open();
            Statement stm = cnn.createStatement();
            k = stm.executeUpdate(SQL);
            this.Close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return k;
    }
}