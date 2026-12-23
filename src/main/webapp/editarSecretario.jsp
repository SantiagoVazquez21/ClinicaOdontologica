<%@page import="logica.Secretario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% Secretario secre = (Secretario) request.getSession().getAttribute("editarSecretario"); %>

<div class="encabezado-pagina">
    <div>
        <h1>Editar secretario</h1>
        <p>Modificá los datos y guardá los cambios</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvEditarSecretario" method="POST">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="dni">DNI</label>
                    <input type="text" class="form-control" id="dni" name="dni"
                           value="<%= secre.getDni()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="fechaNac">Fecha de nacimiento</label>
                    <input type="date" class="form-control" id="fechaNac" name="fechaNac"
                           value="<%= secre.getFechaNacimiento()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="nombre">Nombre</label>
                    <input type="text" class="form-control" id="nombre" name="nombre"
                           value="<%= secre.getNombre()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="apellido">Apellido</label>
                    <input type="text" class="form-control" id="apellido" name="apellido"
                           value="<%= secre.getApellido()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="telefono">Teléfono</label>
                    <input type="text" class="form-control" id="telefono" name="telefono"
                           value="<%= secre.getTelefono()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="direccion">Dirección</label>
                    <input type="text" class="form-control" id="direccion" name="direccion"
                           value="<%= secre.getDireccion()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="sector">Sector</label>
                    <input type="text" class="form-control" id="sector" name="sector"
                           value="<%= secre.getSector()%>" required>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="SvSecretario" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar cambios</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>

