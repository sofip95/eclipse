<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Cliente" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="table-responsive">
	<h3>Cliente Edit</h3>
	<%
		Cliente p = (Cliente)request.getAttribute("cliente");
	
		if(p != null){
	%>
			<form action="clienteEdit" method="post">
				<input type="hidden" name="id" value="<%=p.getId()%>">
				<label>Nombre</label>
				<input type="text" name="nombre" value="<%=p.getNombre()%>"><br>
				<label>Apellido</label>
				<input type="text" name="apellido" value="<%=p.getApellido()%>"><br>
				<label>Correo</label>
				<input type="text" name="correo" value="<%=p.getCorreo()%>"><br>
				<label>Intereses</label>
				<input type="text" name="intereses" value="<%=p.getIntereses()%>"><br>
				<input type="submit" value="Update Cliente">
			</form>
	<%	
		}
	%>
	</div>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />
