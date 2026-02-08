package em.pw.gestionventas;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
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
 * Servlet implementation class ProductEdit
 */
@WebServlet("/productEdit")
public class ProductEdit extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ProductEdit() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String pId = (String)request.getParameter("pid");
		
		String databaseUrl = "jdbc:mysql://localhost:3306/eam_2024N";
		Connection dbConnection;
		ResultSet rs = null;
		
		Product p = null;
				
		try {
			dbConnection = DriverManager.getConnection(databaseUrl, "root", "");
			
			String sql = "SELECT * from products_example WHERE id = ?";
			
			PreparedStatement ps = dbConnection.prepareStatement(sql);		
			ps.setInt(1, Integer.parseInt(pId));
			
			rs = ps.executeQuery();
			System.out.println("executeSQL: " + sql);
			
			Integer id;
			String name;
			String brand;
			String details;
			String comments;
			String type;
			int yearOfProduction;
			float USDollarPrice;
			
			while(rs.next()) {
				
				id = rs.getInt("id");
				name = rs.getString("name");
				brand = rs.getString("brand");
				details = rs.getString("details");
				comments = rs.getString("comments");
				type = rs.getString("type");
				yearOfProduction = rs.getInt("year_of_production");
				USDollarPrice = rs.getFloat("us_dollar_price");
			
				
				p = new Product(id, name, brand, details, comments, 
										type, yearOfProduction, USDollarPrice);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		String destination = "productEdit.jsp";
		request.setAttribute("product", p);
		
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
