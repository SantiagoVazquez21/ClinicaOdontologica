<%@page import="logica.Odontologo"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Odontólogos</h1>
        <p>Profesionales registrados en la clínica</p>
    </div>
    <a href="SvCargaUsuarioOdontologos" class="btn btn-primary">
        <i class="fas fa-plus mr-1"></i> Nuevo odontólogo
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table tabla-clinica" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Odontólogo</th>
                        <th>DNI</th>
                        <th>Fecha de nac.</th>
                        <th>Teléfono</th>
                        <th>Dirección</th>
                        <th>Especialidad</th>
                        <th class="text-right">Acciones</th>
                    </tr>
                </thead>

                <%
                    List<Odontologo> listaOdontologos = (List) request.getSession().getAttribute("listaOdontologos");
                %>

                <tbody>
                    <% for (Odontologo odonto : listaOdontologos) { %>
                    <tr>
                        <td class="col-id"><%= odonto.getId() %></td>
                        <td class="nombre"><%= odonto.getNombreCompleto() %></td>
                        <td><%= odonto.getDni() %></td>
                        <td><%= odonto.getFechaNacimiento() %></td>
                        <td><%= odonto.getTelefono() %></td>
                        <td><%= odonto.getDireccion() %></td>
                        <td><span class="etiqueta etiqueta-neutra"><%= odonto.getEspecialidad() %></span></td>
                        <td>
                            <div class="acciones">
                                <form name="editar" action="SvEditarOdontologo" method="GET">
                                    <input type="hidden" name="id" value="<%=odonto.getId()%>">
                                    <button type="submit" class="btn-icono" title="Editar">
                                        <i class="fas fa-pencil-alt"></i>
                                    </button>
                                </form>
                                <form name="eliminar" action="SvEliminarOdontologo" method="POST"
                                      data-confirmar="¿Seguro que querés eliminar este odontólogo?">
                                    <input type="hidden" name="id" value="<%=odonto.getId()%>">
                                    <button type="submit" class="btn-icono peligro" title="Eliminar">
                                        <i class="fas fa-trash-alt"></i>
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@include file="components/bodyfinal.jsp"%>
