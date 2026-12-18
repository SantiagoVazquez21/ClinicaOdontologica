<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Nuevo usuario</h1>
        <p>Creá un acceso para alguien de la clínica</p>
    </div>
</div>

<div class="card mb-4 formulario-angosto">
    <div class="card-body p-4">
        <form class="formulario" action="SvUsuarios" method="POST">
            <div class="form-group">
                <label for="nombreusu">Nombre de usuario</label>
                <input type="text" class="form-control" id="nombreusu" name="nombreusu"
                       autocomplete="off" required>
            </div>
            <div class="form-group">
                <label for="contrasenia">Contraseña</label>
                <input type="password" class="form-control" id="contrasenia" name="contrasenia"
                       autocomplete="new-password" required>
            </div>
            <div class="form-group">
                <label for="rol">Rol</label>
                    <select id="rol" name="rol" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <option value="Odontologo">Odontologo/a</option>
                        <option value="Secretario">Secretario/a</option>
                        <option value="Admin">Administrador</option>
                    </select>
            </div>

            <div class="pie-formulario">
                <a href="SvUsuarios" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar usuario</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
