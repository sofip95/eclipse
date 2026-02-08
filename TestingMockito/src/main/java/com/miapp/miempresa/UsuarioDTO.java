package main.java.com.miapp.miempresa;

public class UsuarioDTO {

	private String nombre;
	private int edad;
	
	public UsuarioDTO(String nombre, int edad) {
		this.nombre = nombre;
		this.edad = edad;
	}
	
	public int getEdad() {
		return edad;
	}
	public String getNombre() {
		return nombre;
	}
	
}
