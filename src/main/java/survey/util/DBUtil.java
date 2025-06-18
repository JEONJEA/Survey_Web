package survey.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.h2.Driver");
        } catch ( ClassNotFoundException e ) {
            e.printStackTrace();
        }
        String url = "jdbc:h2:file:C:/Users/전제서/surveydb;DB_CLOSE_DELAY=-1";

        String user = "sa";
        String pw   = "@qwasd24865";
        return DriverManager.getConnection(url, user, pw);
    }
}
