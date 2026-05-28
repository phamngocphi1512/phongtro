package ConnectionData;
import java.sql.*;

public interface ICONNECTIONDATA {
    void Open();
    void Close();
    int ExecuteUpdateSQL(String SQL);
    ResultSet GetResultSetSQL(String SQL);
}