package main.java.com.miapp.miempresa;

import java.util.ArrayList;
import java.util.List;

public class UsuarioService {

	private List<UsuarioDTO> usuarios = new ArrayList<>();
	
	public void agregarUsuario(UsuarioDTO usuario) {
		usuarios.add(usuario);
	}
	
	public List<UsuarioDTO> obtenerUsuarios(){
		
		return usuarios;
	}
	
}
