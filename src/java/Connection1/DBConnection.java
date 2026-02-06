package Connection1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://mainline.proxy.rlwy.net:16056/railway?useSSL=false&allowPublicKeyRetrieval=true",
                "root",
                "wRUFASsqvfSSiKVxDdQDNHjXZrQmTRTc"
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}
