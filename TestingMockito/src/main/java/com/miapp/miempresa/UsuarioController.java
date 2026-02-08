package main.java.com.miapp.miempresa;

import java.util.List;

public class UsuarioController {
	
	private UsuarioService usuarioService;
	
	public UsuarioController(UsuarioService usuarioService) {
		
		this.usuarioService = usuarioService;
		
	}
	
	public boolean validarDatosUsuario(String nombre, int edad) {
		
		if (nombre == null) {
			return false;
		}
		if(edad < 0 || edad > 120) {
			return false;
		}
		
		return true;
	}
	
	public void registrarUsuario(String nombre, int edad) {
		UsuarioDTO usuario = new UsuarioDTO(nombre, edad);
		usuarioService.agregarUsuario(usuario);
	}
	public List<UsuarioDTO> listarUsuarios(){
		return usuarioService.obtenerUsuarios();
	}
	
}
