import java.sql.Connection;
import java.sql.DriverManager;

public class TestDb {
    public static void main(String[] args) {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost/pharmacy?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC", "root", "ViratKohli18@");
            System.out.println("Connection Success!");
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
