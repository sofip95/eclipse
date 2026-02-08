<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.util.ArrayList" %>
    
<%@page import="eam.pw20251.basicweb.Empleado" %>
<jsp:include page="assets/templates/basic/partials/Header.jsp" />

<div class="container">
  <h2>Empleados</h2>
  <table class="table">
    <thead>
      <tr>
        <th>Id</th>
        <th>Nombre</th>
        <th>Apellido</th>
        <th>Teléfono</th>
        <th>Correo</th>
        <th>Cargo</th>
      </tr>
    </thead>
    <tbody>
      <%
        ArrayList<Empleado> empleados = (ArrayList<Empleado>)request.getAttribute("empleadosList");
        if (empleados == null || empleados.isEmpty()) {
      %>
        <tr><td colspan="6">No records found!</td></tr>
      <%
        } else {
          for (Object obj : empleados) {
            Empleado e = (Empleado) obj;
      %>
        <tr>
          <td><%= e.getId() %></td>
          <td><%= e.getNombre() %></td>
          <td><%= e.getApellido() %></td>
          <td><%= e.getTelefono() %></td>
          <td><%= e.getCorreo() %></td>
          <td><%= e.getCargo() %></td>
          
			<td><a href="empleadoEdit?eid=<%= e.getId()%>">Edit</a></td>
			<td><a href="#" class="delete-employee" data-eid="<%= e.getId()%>">Delete</a></td>
        </tr>
      <%
          }
        }
      %>
    </tbody>
  </table>
</div>

<h3>Add New Employee</h3>
<form id="add-employee-form">
  <div>
    <label for="nombre">Nombre:</label>
    <input type="text" id="nombre" name="nombre" required>
  </div>
  <div>
    <label for="apellido">Apellido:</label>
    <input type="text" id="apellido" name="apellido" required>
  </div>
  <div>
    <label for="telefono">Teléfono:</label>
    <input type="text" id="telefono" name="telefono" required>
  </div>
  <div>
    <label for="correo">Correo:</label>
    <input type="email" id="correo" name="correo" required>
  </div>
  <div>
    <label for="cargo">Cargo:</label>
    <input type="text" id="cargo" name="cargo" required>
  </div>
  <button type="submit">Add Employee</button>
</form>

<script>
document.addEventListener('DOMContentLoaded', function() {
  const deleteLinks = document.querySelectorAll('.delete-employee');
  deleteLinks.forEach(function(link) {
    link.addEventListener('click', function(event) {
      event.preventDefault();
      const eid = this.getAttribute('data-eid');
      if (confirm('Are you sure you want to delete this employee?')) {
        fetch('empleados?action=delete&eid=' + eid, {
          method: 'GET',
          headers: {
            'Accept': 'application/json'
          }
        })
        .then(response => response.json())
        .then(data => {
          if (data.status === 'success') {
            console.log('Employee deleted successfully.');
            this.closest('tr').remove();
          } else {
            console.error('Error deleting employee:', data.message);
          }
        })
        .catch(error => {
          console.error('Error deleting employee:', error);
        });
      }
    });
  });

  const addForm = document.getElementById('add-employee-form');
  addForm.addEventListener('submit', function(event) {
    event.preventDefault();
    const formData = new FormData(addForm);
    const params = new URLSearchParams();
    for (const pair of formData) {
      params.append(pair[0], pair[1]);
    }
    fetch('empleados?action=add', {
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
        console.log('Employee added successfully.');
        addForm.reset();
        // Optionally, refresh the list or append the new employee to the table
      } else {
        console.error('Error adding employee:', data.message);
      }
    })
    .catch(error => {
      console.error('Error adding employee:', error);
    });
  });
});
</script>

<jsp:include page="assets/templates/basic/partials/Footer.jsp" />
