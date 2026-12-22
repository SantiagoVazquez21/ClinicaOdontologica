<%@page import="logica.Usuario"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% List<Usuario> listaUsuarios = (List) request.getSession().getAttribute("listaUsuariosSecretarios"); %>

<div class="encabezado-pagina">
    <div>
        <h1>Nuevo secretario</h1>
        <p>Completá los datos del secretario</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvSecretario" method="POST">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="dni">DNI</label>
                    <input type="text" class="form-control" id="dni" name="dni" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="fechaNac">Fecha de nacimiento</label>
                    <input type="date" class="form-control" id="fechaNac" name="fechaNac" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="nombre">Nombre</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="apellido">Apellido</label>
                    <input type="text" class="form-control" id="apellido" name="apellido" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="telefono">Teléfono</label>
                    <input type="text" class="form-control" id="telefono" name="telefono" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="direccion">Dirección</label>
                    <input type="text" class="form-control" id="direccion" name="direccion" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="sector">Sector</label>
                    <input type="text" class="form-control" id="sector" name="sector" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="usuario">Usuario</label>
                    <select id="usuario" name="usuario" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <% for (Usuario usu : listaUsuarios) { %>
                        <option value="<%=usu.getIdUsuario()%>"><%=usu.getNombreUsu()%></option>
                        <% } %>
                    </select>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="SvSecretario" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar secretario</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
