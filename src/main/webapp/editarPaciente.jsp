<%@page import="logica.Paciente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% Paciente paciente = (Paciente) request.getSession().getAttribute("pacienteEditar"); %>

<div class="encabezado-pagina">
    <div>
        <h1>Editar paciente</h1>
        <p>Modificá los datos y guardá los cambios</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvEditarPaciente" method="POST">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="dni">DNI</label>
                    <input type="text" class="form-control" id="dni" name="dni"
                           value="<%= paciente.getDni()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="fechaNac">Fecha de nacimiento</label>
                    <input type="date" class="form-control" id="fechaNac" name="fechaNac"
                           value="<%= paciente.getFechaNacimiento()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="nombre">Nombre</label>
                    <input type="text" class="form-control" id="nombre" name="nombre"
                           value="<%= paciente.getNombre()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="apellido">Apellido</label>
                    <input type="text" class="form-control" id="apellido" name="apellido"
                           value="<%= paciente.getApellido()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="telefono">Teléfono</label>
                    <input type="text" class="form-control" id="telefono" name="telefono"
                           value="<%= paciente.getTelefono()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="direccion">Dirección</label>
                    <input type="text" class="form-control" id="direccion" name="direccion"
                           value="<%= paciente.getDireccion()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="obraSocial">¿Tiene obra social?</label>
                    <!-- Viene marcada la opción que el paciente ya tenía guardada -->
                    <select id="obraSocial" name="obraSocial" class="custom-select" required>
                        <option value="true" <%= paciente.isTieneOS() ? "selected" : "" %>>Sí</option>
                        <option value="false" <%= paciente.isTieneOS() ? "" : "selected" %>>No</option>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="tipoSangre">Tipo de sangre</label>
                    <input type="text" class="form-control" id="tipoSangre" name="tipoSangre"
                           value="<%= paciente.getTipoSangre()%>" required>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="SvPacientes" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar cambios</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
