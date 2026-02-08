package em.pw.gestionventas;

public class Product {
	
	private Integer id;
	private String name;
	private String brand;
	private String details;
	private String comments;
	private String type;
	private int yearOfProduction;
	private float USDollarPrice;
	
	
	public Integer getId() {
		return id;
	}

	public void setId(Integer id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getBrand() {
		return brand;
	}

	public void setBrand(String brand) {
		this.brand = brand;
	}

	public String getDetails() {
		return details;
	}

	public void setDetails(String details) {
		this.details = details;
	}

	public String getComments() {
		return comments;
	}

	public void setComments(String comments) {
		this.comments = comments;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public int getYearOfProduction() {
		return yearOfProduction;
	}

	public void setYearOfProduction(int yearOfProduction) {
		this.yearOfProduction = yearOfProduction;
	}

	public float getUSDollarPrice() {
		return USDollarPrice;
	}

	public void setUSDollarPrice(float uSDollarPrice) {
		USDollarPrice = uSDollarPrice;
	}
	
	
	public Product() {
		
	}


	public Product(Integer id, String name, String brand, String details, 
					String comments, String type, int yearOfProduction, 
					float USDollarPrice) {

		this.id = id;
		this.name = name;
		this.brand = brand;
		this.details = details;
		this.comments = comments;
		this.type = type;
		this.yearOfProduction = yearOfProduction;
		this.USDollarPrice = USDollarPrice;
	}

}
