<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Empleado" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="table-responsive">
	<h3>Empleado Edit</h3>
	<%
		Empleado p = (Empleado)request.getAttribute("empleado");
	
		if(p != null){
	%>
			<form action="empleadoEdit" method="post">
				<input type="hidden" name="id" value="<%=p.getId()%>">
				<label>Nombre</label>
				<input type="text" name="nombre" value="<%=p.getNombre()%>"><br>
				<label>Apellido</label>
				<input type="text" name="apellido" value="<%=p.getApellido()%>"><br>
				<label>Telefono</label>
				<input type="text" name="telefono" value="<%=p.getTelefono()%>"><br>
				<label>Correo</label>
				<input type="text" name="correo" value="<%=p.getCorreo()%>"><br>
				<label>Cargo</label>
				<input type="text" name="cargo" value="<%=p.getCargo()%>"><br>
				<input type="submit" value="Update Empleado">
			</form>
	<%	
		}
	%>
	</div>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />