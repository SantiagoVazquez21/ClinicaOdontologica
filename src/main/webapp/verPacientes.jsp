<%@page import="logica.Paciente"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Pacientes</h1>
        <p>Listado de pacientes registrados</p>
    </div>
    <a href="altaPacientes.jsp" class="btn btn-primary">
        <i class="fas fa-plus mr-1"></i> Nuevo paciente
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table tabla-clinica" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Paciente</th>
                        <th>DNI</th>
                        <th>Fecha de nac.</th>
                        <th>Teléfono</th>
                        <th>Dirección</th>
                        <th>Obra social</th>
                        <th>Tipo de sangre</th>
                        <th class="text-right">Acciones</th>
                    </tr>
                </thead>

                <%
                    List<Paciente> listaPacientes = (List) request.getSession().getAttribute("listaPacientes");
                %>

                <tbody>
                    <% for (Paciente paciente : listaPacientes) { %>
                    <tr>
                        <td class="col-id"><%= paciente.getId() %></td>
                        <td class="nombre"><%= paciente.getNombre() %> <%= paciente.getApellido() %></td>
                        <td><%= paciente.getDni() %></td>
                        <td><%= paciente.getFechaNacimiento() %></td>
                        <td><%= paciente.getTelefono() %></td>
                        <td><%= paciente.getDireccion() %></td>
                        <td>
                            <% if (paciente.isTieneOS()) { %>
                                <span class="etiqueta etiqueta-si">Sí</span>
                            <% } else { %>
                                <span class="etiqueta etiqueta-no">No</span>
                            <% } %>
                        </td>
                        <td><%= paciente.getTipoSangre() %></td>
                        <td>
                            <div class="acciones">
                                <form name="editar" action="SvEditarPaciente" method="GET">
                                    <input type="hidden" name="id" value="<%=paciente.getId()%>">
                                    <button type="submit" class="btn-icono" title="Editar">
                                        <i class="fas fa-pencil-alt"></i>
                                    </button>
                                </form>
                                <form name="eliminar" action="SvEliminarPaciente" method="POST"
                                      data-confirmar="¿Seguro que querés eliminar este paciente?">
                                    <input type="hidden" name="id" value="<%=paciente.getId()%>">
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
