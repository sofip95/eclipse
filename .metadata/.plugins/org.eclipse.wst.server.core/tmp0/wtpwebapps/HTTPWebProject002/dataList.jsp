<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Product" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="container">
  <h2>Productos</h2>
	<table class="table">
	  <thead>
	    <tr>
	      <th scope="col">Id</th>
	      <th scope="col">Nombre</th>
	      <th scope="col">Categoria</th>
	      <th scope="col">Descripcion</th>
	      <th scope="col">Precio</th>
	      <th scope="col" colspan="2">Actions</th>
	    </tr>
	  </thead>
	  <tbody>
	<%
		ArrayList<Product> products = (ArrayList<Product>)request.getAttribute("productsList");
	
		if(products == null || products.size() <1){
	%>
			<tr><td colspan="10">No records found!</td></tr>
		
	<%	
		} else {
			for(int i = 0; i <products.size(); i++){
				Product p = products.get(i);
			
	%>
		<tr>
			<th scope="row"><%= p.getId()%></th>
			<td><%= p.getNombre()%></td>
			<td><%= p.getCategoria()%></td>
			<td><%= p.getDescripcion()%></td>
			<td><%= p.getPrecio()%></td>
			<td><a href="productEdit?pid=<%= p.getId()%>">Edit</a></td>
			<td><a href="#" class="delete-product" data-pid="<%= p.getId()%>">Delete</a></td>
		</tr>
	<%		
			}
		}
	%>
	  </tbody>
</table>

<h3>Add New Product</h3>
<form id="add-product-form">
  <div>
    <label for="nombre">Nombre:</label>
    <input type="text" id="nombre" name="nombre" required>
  </div>
  <div>
    <label for="categoria">Categoria:</label>
    <input type="text" id="categoria" name="categoria" required>
  </div>
  <div>
    <label for="descripcion">Descripcion:</label>
    <input type="text" id="descripcion" name="descripcion" required>
  </div>
  <div>
    <label for="precio">Precio:</label>
    <input type="number" step="0.01" id="precio" name="precio" required>
  </div>
  <button type="submit">Add Product</button>
</form>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const deleteLinks = document.querySelectorAll('.delete-product');
  deleteLinks.forEach(function(link) {
    link.addEventListener('click', function(event) {
      event.preventDefault();
      const pid = this.getAttribute('data-pid');
      if (confirm('Are you sure you want to delete this product?')) {
        fetch('productEdit?action=delete&pid=' + pid, {
          method: 'GET',
          headers: {
            'Accept': 'application/json'
          }
        })
        .then(response => response.json())
        .then(data => {
          if (data.status === 'success') {
            console.log('Product deleted successfully.');
            this.closest('tr').remove();
          } else {
            console.error('Error deleting product:', data.message);
          }
        })
        .catch(error => {
          console.error('Error deleting product:', error);
        });
      }
    });
  });

  const addForm = document.getElementById('add-product-form');
  addForm.addEventListener('submit', function(event) {
    event.preventDefault();
    const formData = new FormData(addForm);
    const params = new URLSearchParams();
    for (const pair of formData) {
      params.append(pair[0], pair[1]);
    }
    fetch('productEdit?action=add', {
      method: 'POST',
      body: params,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/x-www-form-urlencoded'
      }
    })
    .then(response => response.json())
    .then(data => {
      if (data.status === 'success') {
        console.log('Product added successfully.');
        addForm.reset();
        // Optionally, refresh the list or append the new product to the table
      } else {
        console.error('Error adding product:', data.message);
      }
    })
    .catch(error => {
      console.error('Error adding product:', error);
    });
  });
});
</script>
<jsp:include page="assets/templates/basic/partials/Footer.jsp" />


