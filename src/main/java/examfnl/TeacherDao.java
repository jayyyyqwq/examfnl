package examfnl;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
public class TeacherDao 
{
	public static int registerTeacher(Teacher teacher) {
        int status = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");

            PreparedStatement ps = con.prepareStatement("INSERT INTO teacher (t_user, t_pass) VALUES (?, ?)");
            ps.setString(1, teacher.getUsername());
            ps.setString(2, teacher.getPassword());

            status = ps.executeUpdate();

            ps.close();
            con.close();
        } 
        catch (Exception e)
        {
        	System.out.println(e);
        }

        return status;
    }
    
	
}
