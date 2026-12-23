<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Hola, <%= request.getSession().getAttribute("usuario") %></h1>
        <p>¿Qué querés hacer hoy?</p>
    </div>
</div>

<div class="row">
    <% if (rol.equals("Admin")) { %>
    <div class="col-md-6 col-xl-4 mb-4">
        <a class="acceso" href="SvOdontologos">
            <div class="acceso-icono"><i class="fas fa-user-md"></i></div>
            <div>
                <h2>Odontólogos</h2>
                <p>Ver, editar y dar de alta profesionales</p>
            </div>
        </a>
    </div>
    <% } %>
    <% if (rol.equals("Admin")) { %>
    <div class="col-md-6 col-xl-4 mb-4">
        <a class="acceso" href="SvSecretario">
            <div class="acceso-icono"><i class="fas fa-user-tie"></i></div>
            <div>
                <h2>Secretarios</h2>
                <p>Ver, editar y dar de alta secretarios</p>
            </div>
        </a>
    </div>
    <% } %>
    <% if (rol.equals("Admin") || rol.equals("Secretario")) { %>
    <div class="col-md-6 col-xl-4 mb-4">
        <a class="acceso" href="SvPacientes">
            <div class="acceso-icono"><i class="fas fa-users"></i></div>
            <div>
                <h2>Pacientes</h2>
                <p>Consultar y mantener la ficha de cada paciente</p>
            </div>
        </a>
    </div>
    <% } %>
    <% if (rol.equals("Admin")) { %>
    <div class="col-md-6 col-xl-4 mb-4">
        <a class="acceso" href="SvUsuarios">
            <div class="acceso-icono"><i class="fas fa-user-cog"></i></div>
            <div>
                <h2>Usuarios</h2>
                <p>Administrar quién puede ingresar al sistema</p>
            </div>
        </a>
    </div>
    <% } %>
    <% if (rol.equals("Admin") || rol.equals("Secretario") || rol.equals("Odontologo")) { %>
    <div class="col-md-6 col-xl-4 mb-4">
        <a class="acceso" href="SvTurno">
            <div class="acceso-icono"><i class="fas fa-calendar-check"></i></div>
            <div>
                <h2>Turnos</h2>
                <p>Consultar y agregar nuevos turnos</p>
            </div>
        </a>
    </div>
    <% } %>
</div>

<%@include file="components/bodyfinal.jsp"%>
