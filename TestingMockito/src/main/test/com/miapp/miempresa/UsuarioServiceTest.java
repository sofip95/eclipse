package main.test.com.miapp.miempresa;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import main.java.com.miapp.miempresa.UsuarioDTO;
import main.java.com.miapp.miempresa.UsuarioService;

class UsuarioServiceTest {

	UsuarioService service;
	
	@BeforeEach
	void antes() {
		service = new UsuarioService();
	}
	
	@AfterEach
	void despues() {
		System.out.println("Test terminado");
	}
	
	@DisplayName("Probando Agregar Usuario")
	@Test
	void testAgregarUsuario() {
		UsuarioDTO usuario = new UsuarioDTO("EAM", 40);
		service.agregarUsuario(usuario);
		List<UsuarioDTO> usuarios = service.obtenerUsuarios();
		assertEquals(1, usuarios.size());
		assertEquals(usuarios.get(0).getEdad(), 40);
		assertEquals(usuarios.get(0).getNombre(), "EAM");
	}
	
}
