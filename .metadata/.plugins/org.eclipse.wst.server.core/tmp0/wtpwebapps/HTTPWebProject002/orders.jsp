<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
        <%@page import="java.util.ArrayList" %>
    
<%@page import="eam.pw20251.basicweb.Venta" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="container">
  <h2>Ventas</h2>
  <table class="table">
    <thead>
      <tr>
        <th>Id</th>
        <th>Id Producto</th>
        <th>Id Cliente</th>
        <th>Fecha Venta</th>
      </tr>
    </thead>
    <tbody>
      <%
        ArrayList<Venta> ventas = (ArrayList<Venta>) request.getAttribute("ventasList");
        if (ventas == null || ventas.isEmpty()) {
      %>
        <tr><td colspan="4">No records found!</td></tr>
      <%
        } else {
          for (Object obj : ventas) {
            Venta v = (Venta) obj;
      %>
        <tr>
          <td><%= v.getId() %></td>
          <td><%= v.getId_producto() %></td>
          <td><%= v.getId_cliente() %></td>
          <td><%= v.getFecha_venta() %></td>
          
			<td><a href="ventaEdit?vid=<%= v.getId()%>">Edit</a></td>
			<td><a href="#" class="delete-sale" data-vid="<%= v.getId()%>">Delete</a></td>
        </tr>
      <%
          }
        }
      %>
    </tbody>
  </table>
</div>

<h3>Add New Sale</h3>
<form id="add-sale-form">
  <div>
    <label for="id_producto">Id Producto:</label>
    <input type="number" id="id_producto" name="id_producto" required>
  </div>
  <div>
    <label for="id_cliente">Id Cliente:</label>
    <input type="number" id="id_cliente" name="id_cliente" required>
  </div>
  <div>
    <label for="fecha_venta">Fecha Venta:</label>
    <input type="date" id="fecha_venta" name="fecha_venta" required>
  </div>
  <button type="submit">Add Sale</button>
</form>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const deleteLinks = document.querySelectorAll('.delete-sale');
  deleteLinks.forEach(function(link) {
    link.addEventListener('click', function(event) {
      event.preventDefault();
      const vid = this.getAttribute('data-vid');
      if (confirm('Are you sure you want to delete this sale?')) {
        fetch('ventaEdit?action=delete&vid=' + vid, {
          method: 'GET',
          headers: {
            'Accept': 'application/json'
          }
        })
        .then(response => response.json())
        .then(data => {
          if (data.status === 'success') {
            console.log('Sale deleted successfully.');
            this.closest('tr').remove();
          } else {
            console.error('Error deleting sale:', data.message);
          }
        })
        .catch(error => {
          console.error('Error deleting sale:', error);
        });
      }
    });
  });

  const addForm = document.getElementById('add-sale-form');
  addForm.addEventListener('submit', function(event) {
    event.preventDefault();
    const formData = new FormData(addForm);
    const params = new URLSearchParams();
    for (const pair of formData) {
      params.append(pair[0], pair[1]);
    }
    fetch('ventaEdit?action=add', {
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
        console.log('Sale added successfully.');
        addForm.reset();
        // Optionally, refresh the list or append the new sale to the table
      } else {
        console.error('Error adding sale:', data.message);
      }
    })
    .catch(error => {
      console.error('Error adding sale:', error);
    });
  });
});
</script>

<jsp:include page="assets/templates/basic/partials/Footer.jsp" />
