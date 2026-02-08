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
				<label>Name</label>
				<textarea rows="10" cols="30" name="name"><%=p.getName()%></textarea><br>
				<label>Brand</label>
				<input type="text" name="brand" value="<%=p.getBrand()%>"><br>
				<label>Details</label>
				<textarea rows="10" cols="30" name="details"><%=p.getDetails()%></textarea><br>
				<label>Comments</label>
				<textarea rows="10" cols="30" name="comments"><%=p.getComments()%></textarea><br>
				<label>Type</label>
				<input type="text" name="type" value="<%=p.getType()%>"><br>
				<label>Year of Production</label>
				<input type="text" name="year_of_production" value="<%=p.getYearOfProduction()%>"><br>
				<label>Price (US Dollar)</label>
				<input type="text" name="us_dollar_price" value="<%=p.getUSDollarPrice()%>"><br>
				<input type="submit" value="Update Product">
			</form>
	<%	
		}
	%>
	</div>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />