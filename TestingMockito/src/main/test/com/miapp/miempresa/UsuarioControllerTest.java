package main.test.com.miapp.miempresa;

import static org.junit.jupiter.api.Assertions.*;

import java.util.ArrayList;
import java.util.List;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import main.java.com.miapp.miempresa.UsuarioController;
import main.java.com.miapp.miempresa.UsuarioDTO;
import main.java.com.miapp.miempresa.UsuarioService;

class UsuarioControllerTest {

	UsuarioDTO usuario;
	UsuarioService mockService;
	UsuarioController controller;
	
	@BeforeEach
	void antes() {
		usuario = new UsuarioDTO("EAM",40);
		mockService = Mockito.mock(UsuarioService.class);
		controller = new UsuarioController(mockService);
		
	}
	
	@AfterEach 
	void despues() {
		System.out.println("Test terminado");
	}
	
	@DisplayName("Probando validarDatosUsuario")
	@Test
	void testvalidarDatosUsuario() {
		boolean validarNombreNull = controller.validarDatosUsuario(null, 40);
		assertFalse(validarNombreNull);
		boolean validarEdadNoValida = controller.validarDatosUsuario("EAM", -1);
		assertFalse(validarEdadNoValida);
		boolean validarEdadNombreValido = controller.validarDatosUsuario("EAM", 38);
		assertTrue(validarEdadNombreValido);
	}
	
	@DisplayName("Probando registro de usuario con mocking")
	@Test
	void testRegistrarUsuario() {
		controller.registrarUsuario("EAM", 40);
		Mockito.verify(mockService, Mockito.times(1)).agregarUsuario(Mockito.any(UsuarioDTO.class));
	}
	
	@DisplayName("Probando listar usuarios con mocking")
	@Test
	void testListarUsuarios() {
		List<UsuarioDTO> usuarios = new ArrayList<>();
		usuarios.add(usuario);
		Mockito.when(mockService.obtenerUsuarios()).thenReturn(usuarios);
		
		List<UsuarioDTO> lista = controller.listarUsuarios();
		assertEquals(1, lista.size());
		assertEquals("EAM", lista.get(0).getNombre());
		assertEquals(40, lista.get(0).getEdad());
	}

}
