package examfnl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class QuestionDao 
{
	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/exam", "root", "jay1234");
		} catch (Exception e) {
			System.out.println(e);
		}
		return con;
	}

	public static int addQuestion(Question q) 
	{
		int status = 0;
		try {
			Connection con = getConnection();
			PreparedStatement ps = con.prepareStatement(
				"INSERT INTO question(q_id, scode, question, op1, op2, op3, op4, ans) VALUES(?,?,?,?,?,?,?,?)"
			);
			ps.setInt(1, q.getQ_id());
			ps.setString(2, q.getScode());
			ps.setString(3, q.getQuestion());
			ps.setString(4, q.getOp1());
			ps.setString(5, q.getOp2());
			ps.setString(6, q.getOp3());
			ps.setString(7, q.getOp4());
			ps.setString(8, q.getAns());

			status = ps.executeUpdate();

			ps.close();
			con.close();
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;
	}
	public static List<String> getAllSubjectCodes() {
	    List<String> codes = new ArrayList<>();
	    try (Connection con = getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT DISTINCT scode FROM question");
	         ResultSet rs = ps.executeQuery()) {
	        while (rs.next()) {
	            codes.add(rs.getString("scode"));
	        }
	    } catch (Exception e) {
	        System.out.println(e);
	    }
	    return codes;
	}
	public static List<Question> getQuestionsBySubject(String scode) 
	{
	    List<Question> list = new ArrayList<>();
	    try (Connection con = getConnection();
	         PreparedStatement ps = con.prepareStatement("SELECT * FROM question WHERE scode = ?")) {
	        ps.setString(1, scode);
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Question q = new Question();
	            q.setQ_id(rs.getInt("q_id"));
	            q.setScode(rs.getString("scode"));
	            q.setQuestion(rs.getString("question"));
	            q.setOp1(rs.getString("op1"));
	            q.setOp2(rs.getString("op2"));
	            q.setOp3(rs.getString("op3"));
	            q.setOp4(rs.getString("op4"));
	            q.setAns(rs.getString("ans"));
	            list.add(q);
	        }
	    } catch (Exception e) {
	        System.out.println(e);
	    }
	    return list;
	}
	public static List<Question> getQuestionsBySubcode(String subcode) {
	    List<Question> list = new ArrayList<>();
	    try {
	        Connection con = getConnection();
	        PreparedStatement ps = con.prepareStatement("SELECT * FROM question WHERE scode = ?");
	        ps.setString(1, subcode);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Question q = new Question();
	            q.setQ_id(rs.getInt("q_id"));
	            q.setScode(rs.getString("scode"));
	            q.setQuestion(rs.getString("question"));
	            q.setOp1(rs.getString("op1"));
	            q.setOp2(rs.getString("op2"));
	            q.setOp3(rs.getString("op3"));
	            q.setOp4(rs.getString("op4"));
	            q.setAns(rs.getString("ans"));
	            list.add(q);
	        }

	        rs.close();
	        ps.close();
	        con.close();
	    } catch (Exception e) {
	        System.out.println("Error in getQuestionsBySubcode: " + e);
	    }
	    return list;
	}


}


