package examfnl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class StudentDao {
    
    public static int registerStudent(Student student) {
        int status = 0;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

            PreparedStatement ps = con.prepareStatement("INSERT INTO student (s_user, s_pass) VALUES (?, ?)");
            ps.setString(1, student.getUsername());
            ps.setString(2, student.getPassword());

            status = ps.executeUpdate();

            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public static Student validateStudent(String username, String password) {
        Student student = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM student WHERE s_user = ? AND s_pass = ?");
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                student = new Student();
                student.setUsername(rs.getString("s_user"));
                student.setPassword(rs.getString("s_pass"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }
}

