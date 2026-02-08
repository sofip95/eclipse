<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Venta" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="table-responsive">
	<h3>Venta Edit</h3>
	<%
		Venta p = (Venta)request.getAttribute("venta");
	
		if(p != null){
	%>
			<form action="ventaEdit" method="post">
				<input type="hidden" name="id" value="<%=p.getId()%>">
				<label>Id Producto</label>
				<input type="text" name="id_producto" value="<%=p.getId_producto()%>"><br>
				<label>Id Cliente</label>
				<input type="text" name="id_cliente" value="<%=p.getId_cliente()%>"><br>
				<label>Fecha Venta</label>
				<input type="date" name="fecha_venta" value="<%=p.getFecha_venta()%>"><br>
				<input type="submit" value="Update Venta">
			</form>
	<%	
		}
	%>
	</div>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />