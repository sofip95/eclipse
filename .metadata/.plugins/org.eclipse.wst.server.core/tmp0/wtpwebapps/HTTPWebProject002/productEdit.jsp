<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Product" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="table-responsive">
	<h3>Product Edit</h3>
	<%
		Product p = (Product)request.getAttribute("product");
	
		if(p != null){
	%>
			<form action="productEdit" method="post">
				<input type="hidden" name="id" value="<%=p.getId()%>">
				<label>Nombre</label>
				<input type="text" name="nombre" value="<%=p.getNombre()%>"><br>
				<label>Categoria</label>
				<input type="text" name="categoria" value="<%=p.getCategoria()%>"><br>
				<label>Descripcion</label>
				<input type="text" name="descripcion" value="<%=p.getDescripcion()%>"><br>
				<label>Precio</label>
				<input type="text" name="precio" value="<%=p.getPrecio()%>"><br>
				<input type="submit" value="Update Product">
			</form>
	<%	
		}
	%>
	</div>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />