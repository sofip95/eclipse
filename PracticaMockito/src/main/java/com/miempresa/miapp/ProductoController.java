package main.java.com.miempresa.miapp;

import java.util.List;

public class ProductoController {
	private ProductoService productoService;

	public ProductoController(ProductoService productoService) {
		this.productoService = productoService;
	}

	public boolean validarProducto(String nombre, double precio) {
		if (nombre == null || nombre.isEmpty()) {
			return false;
		}
		if (precio < 0) {
			return false;
		}
		return true;
	}

	public void registrarProducto(String nombre, double precio) {
		if (validarProducto(nombre, precio)) {
			ProductoDTO producto = new ProductoDTO(nombre, precio);
			productoService.agregarProducto(producto);
		}
	}

	public List<ProductoDTO> listarProductos() {
		return productoService.obetenerProductos();
	}
}
