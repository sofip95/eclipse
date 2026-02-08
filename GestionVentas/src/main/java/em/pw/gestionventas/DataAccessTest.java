package em.pw.gestionventas;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;
import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import java.sql.Statement;
import java.util.ArrayList;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;



/**
 * Servlet implementation class DataAccessTest
 */
@WebServlet("/data")
public class DataAccessTest extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DataAccessTest() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		Connection conn = null;
		ResultSet rs = null;
		Statement stmt = null;
		ArrayList<Product> products = null;
		
		String databaseUrl = "jdbc:mysql://localhost:3306/gestionventas";
		
		try {
			Class.forName("com.mysql.jdbc.Driver");
			conn = DriverManager.getConnection(databaseUrl, "root", "55429387");
			
			if (conn != null) {
				System.out.println("Successfully connected to MySQL database eam_2024N");
			}
			
			String sql = "SELECT * from products_example";
			
			stmt = conn.createStatement(ResultSet.TYPE_SCROLL_SENSITIVE, ResultSet.CONCUR_READ_ONLY);
			
			if (stmt.execute(sql)) {
				System.out.println("executeSQL: " + sql);
				rs = stmt.getResultSet();
				
				Integer id;
				String name;
				String brand;
				String details;
				String comments;
				String type;
				int yearOfProduction;
				float USDollarPrice;
				
				products = new ArrayList<Product>();
				while(rs.next()) {
					
					id = rs.getInt("id");
					name = rs.getString("name");
					brand = rs.getString("brand");
					details = rs.getString("details");
					comments = rs.getString("comments");
					type = rs.getString("type");
					yearOfProduction = rs.getInt("year_of_production");
					USDollarPrice = rs.getFloat("us_dollar_price");
				
					
					Product p = new Product(id, name, brand, details, comments, 
											type, yearOfProduction, USDollarPrice);
					
					products.add(p);
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} finally {
			
			if (rs != null) {
				
				try {
					rs.close();
					System.out.println("Close RS");
				} catch (SQLException sqlEx) {
				
				} // ignore
	
				rs = null;
				System.out.println("NULL RS");
			}
	
			if (stmt != null) {
				try {
					stmt.close();
				} catch (SQLException sqlEx) {
				
				} // ignore

				stmt = null;
			}
		}
		
		String destination = "dataList.jsp";
		request.setAttribute("productsList", products);
		RequestDispatcher requestDispatcher = request.getRequestDispatcher(destination);
		requestDispatcher.forward(request, response);	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
