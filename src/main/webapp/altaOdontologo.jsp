<%@page import="logica.Usuario"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% List<Usuario> listaUsuarios = (List) request.getSession().getAttribute("listaUsuariosOdontologos"); %>

<div class="encabezado-pagina">
    <div>
        <h1>Nuevo odontólogo</h1>
        <p>Completá los datos del profesional</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvOdontologos" method="POST">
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
                    <label for="especialidad">Especialidad</label>
                    <input type="text" class="form-control" id="especialidad" name="especialidad"
                           placeholder="Ortodoncia" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="horarioInicio">Horario de entrada</label>
                    <input type="time" class="form-control" id="horarioInicio" name="horarioInicio"
                           placeholder="09:00" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="horarioFin">Horario de salida</label>
                    <input type="time" class="form-control" id="horarioFin" name="horarioFin"
                           placeholder="19:00" required>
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
                <a href="SvOdontologos" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar odontólogo</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
