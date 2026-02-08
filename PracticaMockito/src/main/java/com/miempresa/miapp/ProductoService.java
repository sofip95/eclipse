package main.java.com.miempresa.miapp;

import java.util.ArrayList;
import java.util.List;

public class ProductoService {
	private List<ProductoDTO> productos = new ArrayList<ProductoDTO>();
	
	public void agregarProducto(ProductoDTO producto) {
		productos.add(producto);
	}
	
	public List<ProductoDTO> obetenerProductos(){
		return productos;
	}
}
