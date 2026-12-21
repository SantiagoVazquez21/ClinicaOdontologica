<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Nuevo paciente</h1>
        <p>Completá los datos del paciente</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvPacientes" method="POST">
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
                    <label for="obraSocial">¿Tiene obra social?</label>
                    <!-- El servlet lee este valor con Boolean.parseBoolean, por eso viaja "true" / "false" -->
                    <select id="obraSocial" name="obraSocial" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <option value="true">Sí</option>
                        <option value="false">No</option>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="tipoSangre">Tipo de sangre</label>
                    <select id="tipoSangre" name="tipoSangre" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                    </select>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="SvPacientes" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar paciente</button>
            </div>
        </form>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
