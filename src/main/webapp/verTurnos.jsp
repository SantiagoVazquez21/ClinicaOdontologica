<%@page import="logica.Turno"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Turnos</h1>
        <p>Listado de turnos registrados</p>
    </div>
    <a href="altaTurno.jsp" class="btn btn-primary">
        <i class="fas fa-plus mr-1"></i> Nuevo turno
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table tabla-clinica" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Fecha</th>
                        <th>Hora</th>
                        <th>Afección</th>
                        <th>Paciente</th>
                        <th>Odontólogo</th>
                        <th class="text-right">Acciones</th>
                    </tr>
                </thead>

                <%
                    List<Turno> listaTurnos = (List) request.getSession().getAttribute("listaTurnos");
                %>

                <tbody>
                    <% for (Turno turno : listaTurnos) { %>
                    <tr>
                        <td class="col-id"><%= turno.getIdTurno() %></td>
                        <td><%= turno.getFechaTurno() %></td>
                        <td><%= turno.getHoraTurno() %></td>
                        <td><%= turno.getAfeccion() %></td>
                        <td><%= turno.getPaciente().getNombre() %> <%= turno.getPaciente().getApellido() %></td>
                        <td><%= turno.getOdontologo().getNombre() %> <%= turno.getOdontologo().getApellido() %></td>
                        <td>
                            <div class="acciones">
                                <form name="editar" action="SvEditarTurno" method="GET">
                                    <input type="hidden" name="id" value="<%=turno.getIdTurno()%>">
                                    <button type="submit" class="btn-icono" title="Editar">
                                        <i class="fas fa-pencil-alt"></i>
                                    </button>
                                </form>
                                <form name="eliminar" action="SvEliminarTurno" method="POST"
                                      data-confirmar="¿Seguro que querés eliminar este turno?">
                                    <input type="hidden" name="id" value="<%=turno.getIdTurno()%>">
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
