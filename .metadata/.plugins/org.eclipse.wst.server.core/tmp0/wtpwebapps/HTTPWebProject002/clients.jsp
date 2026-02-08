<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList" %>
<%@page import="eam.pw20251.basicweb.Cliente" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="container">
  <h2>Clientes</h2>
  <table class="table">
    <thead>
      <tr>
        <th>Id</th>
        <th>Nombre</th>
        <th>Apellido</th>
        <th>Correo</th>
        <th>Intereses</th>
      </tr>
    </thead>
    <tbody>
      <%
        ArrayList<Cliente> clientes = (ArrayList<Cliente>) request.getAttribute("clientsList");
        if (clientes == null || clientes.isEmpty()) {
      %>
        <tr><td colspan="5">No records found!</td></tr>
      <%
        } else {
          for (Object obj : clientes) {
            Cliente c = (Cliente) obj;
      %>
        <tr>
          <td><%= c.getId() %></td>
          <td><%= c.getNombre() %></td>
          <td><%= c.getApellido() %></td>
          <td><%= c.getCorreo() %></td>
          <td><%= c.getIntereses() %></td>
          <td><a href="clienteEdit?cid=<%= c.getId()%>">Edit</a></td>
          <td><a href="#" class="delete-client" data-cid="<%= c.getId()%>">Delete</a></td>
        </tr>
      <%
          }
        }
      %>
    </tbody>
  </table>
</div>

<h3>Add New Client</h3>
<form id="add-client-form">
  <div>
    <label for="nombre">Nombre:</label>
    <input type="text" id="nombre" name="nombre" required>
  </div>
  <div>
    <label for="apellido">Apellido:</label>
    <input type="text" id="apellido" name="apellido" required>
  </div>
  <div>
    <label for="correo">Correo:</label>
    <input type="email" id="correo" name="correo" required>
  </div>
  <div>
    <label for="intereses">Intereses:</label>
    <input type="text" id="intereses" name="intereses" required>
  </div>
  <button type="submit">Add Client</button>
</form>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const deleteLinks = document.querySelectorAll('.delete-client');
  deleteLinks.forEach(function(link) {
    link.addEventListener('click', function(event) {
      event.preventDefault();
      const cid = this.getAttribute('data-cid');
      if (confirm('Are you sure you want to delete this client?')) {
        fetch('clientes?action=delete&cid=' + cid, {
          method: 'GET',
          headers: {
            'Accept': 'application/json'
          }
        })
        .then(response => response.json())
        .then(data => {
          if (data.status === 'success') {
            console.log('Client deleted successfully.');
            this.closest('tr').remove();
          } else {
            console.error('Error deleting client:', data.message);
          }
        })
        .catch(error => {
          console.error('Error deleting client:', error);
        });
      }
    });
  });

  const addForm = document.getElementById('add-client-form');
  addForm.addEventListener('submit', function(event) {
    event.preventDefault();
    const formData = new FormData(addForm);
    const params = new URLSearchParams();
    for (const pair of formData) {
      params.append(pair[0], pair[1]);
    }
    fetch('clientes?action=add', {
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
        console.log('Client added successfully.');
        addForm.reset();
        // Optionally, refresh the list or append the new client to the table
      } else {
        console.error('Error adding client:', data.message);
      }
    })
    .catch(error => {
      console.error('Error adding client:', error);
    });
  });
});
</script>

<jsp:include page="assets/templates/basic/partials/Footer.jsp" />
