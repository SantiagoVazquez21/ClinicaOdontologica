<%@page import="logica.Secretario"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Secretarios</h1>
        <p>Secretarios registrados en la clínica</p>
    </div>
    <a href="SvCargaUsuarioSecretarios" class="btn btn-primary">
        <i class="fas fa-plus mr-1"></i> Nuevo secretario
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table tabla-clinica" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Secretario</th>
                        <th>DNI</th>
                        <th>Fecha de nac.</th>
                        <th>Teléfono</th>
                        <th>Dirección</th>
                        <th>Sector</th>
                        <th class="text-right">Acciones</th>
                    </tr>
                </thead>

                <%
                    List<Secretario> listaSecretarios = (List) request.getSession().getAttribute("listaSecretarios");
                %>

                <tbody>
                    <% for (Secretario secre : listaSecretarios) { %>
                    <tr>
                        <td class="col-id"><%= secre.getId() %></td>
                        <td class="nombre"><%= secre.getNombreCompleto() %></td>
                        <td><%= secre.getDni() %></td>
                        <td><%= secre.getFechaNacimiento() %></td>
                        <td><%= secre.getTelefono() %></td>
                        <td><%= secre.getDireccion() %></td>
                        <td><span class="etiqueta etiqueta-neutra"><%= secre.getSector() %></span></td>
                        <td>
                            <div class="acciones">
                                <form name="editar" action="SvEditarSecretario" method="GET">
                                    <input type="hidden" name="id" value="<%=secre.getId()%>">
                                    <button type="submit" class="btn-icono" title="Editar">
                                        <i class="fas fa-pencil-alt"></i>
                                    </button>
                                </form>
                                <form name="eliminar" action="SvEliminarSecretario" method="POST"
                                      data-confirmar="¿Seguro que querés eliminar este odontólogo?">
                                    <input type="hidden" name="id" value="<%=secre.getId()%>">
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

