<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Product" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="container">
	<table class="table">
	  <thead>
	    <tr>
	      <th scope="col">Id</th>
	      <th scope="col">Name</th>
	      <th scope="col">Brand</th>
	      <th scope="col">Details</th>
	      <th scope="col">Comments</th>
	      <th scope="col">Type</th>
	      <th scope="col">Year Of Production</th>
	      <th scope="col">Price (USD)</th>
	      <th scope="col" colspan="2">Actions</th>
	    </tr>
	  </thead>
	  <tbody>
	<%
		ArrayList<Product> products = (ArrayList<Product>)request.getAttribute("productsList");
	
		if(products.size() <1){
	%>
			<tr><td colspan="10">No records found!</td></tr>
		
	<%	
		} else {
			for(int i = 0; i <products.size(); i++){
				Product p = products.get(i);
			
	%>
		<tr>
			<th scope="row"><%= p.getId()%></th>
			<td><%= p.getName()%></td>
			<td><%= p.getBrand()%></td>
			<td><%= p.getDetails().substring(20)%></td>
			<td><%= p.getComments().substring(20)%></td>
			<td><%= p.getType()%></td>
			<td><%= p.getYearOfProduction()%></td>
			<td>$<%= p.getUSDollarPrice()%></td>
			<td><a href="productEdit?pid=<%= p.getId()%>">Edit</a></td>
			<td><a href="productDelete?pid=<%= p.getId()%>">Delete</a></td>
		</tr>
	<%		
			}
		}
	%>
	  </tbody>
	</table>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />
</div>
</body>
</html>


