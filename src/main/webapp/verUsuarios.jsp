<%@page import="logica.Usuario"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<div class="encabezado-pagina">
    <div>
        <h1>Usuarios</h1>
        <p>Personas que pueden ingresar al sistema</p>
    </div>
    <a href="altaUsuario.jsp" class="btn btn-primary">
        <i class="fas fa-plus mr-1"></i> Nuevo usuario
    </a>
</div>

<div class="card mb-4">
    <div class="card-body">
        <div class="table-responsive">
            <table class="table tabla-clinica" id="dataTable" width="100%" cellspacing="0">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre de usuario</th>
                        <th>Rol</th>
                        <th class="text-right">Acciones</th>
                    </tr>
                </thead>

                <%
                    List<Usuario> listaUsuarios = (List) request.getSession().getAttribute("listaUsuarios");
                %>

                <tbody>
                    <% for (Usuario usu : listaUsuarios) { %>
                    <tr>
                        <td class="col-id"><%= usu.getIdUsuario() %></td>
                        <td class="nombre"><%= usu.getNombreUsu() %></td>
                        <td><span class="etiqueta etiqueta-neutra"><%= usu.getRol() %></span></td>
                        <td>
                            <div class="acciones">
                                <form name="editar" action="SvEditarUsuario" method="GET">
                                    <input type="hidden" name="id" value="<%=usu.getIdUsuario()%>">
                                    <button type="submit" class="btn-icono" title="Editar">
                                        <i class="fas fa-pencil-alt"></i>
                                    </button>
                                </form>
                                <form name="eliminar" action="SvEliminarUsuario" method="POST"
                                      data-confirmar="¿Seguro que querés eliminar este usuario?">
                                    <input type="hidden" name="id" value="<%=usu.getIdUsuario()%>">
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
