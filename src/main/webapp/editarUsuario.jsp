<%@page import="logica.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% Usuario usu = (Usuario) request.getSession().getAttribute("usuarioEditar"); %>

<div class="encabezado-pagina">
    <div>
        <h1>Editar usuario</h1>
        <p>Modificá los datos y guardá los cambios</p>
    </div>
</div>

<div class="card mb-4 formulario-angosto">
    <div class="card-body p-4">
        <form class="formulario" action="SvEditarUsuario" method="POST">
            <div class="form-group">
                <label for="nombreusu">Nombre de usuario</label>
                <input type="text" class="form-control" id="nombreusu" name="nombreusu"
                       value="<%= usu.getNombreUsu()%>" autocomplete="off" required>
            </div>
            <div class="form-group">
                <label for="contrasenia">Contraseña</label>
                <input type="password" class="form-control" id="contrasenia" name="contrasenia"
                       value="<%= usu.getContrasenia()%>" autocomplete="new-password" required>
            </div>
            <div class="form-group">
                <label for="rol">Rol</label>
                <input type="text" class="form-control" id="rol" name="rol"
                       value="<%= usu.getRol()%>" required>
            </div>

            <div class="pie-formulario">
                <a href="SvUsuarios" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar cambios</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
