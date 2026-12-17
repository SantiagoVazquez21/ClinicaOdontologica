<%@page import="logica.Paciente"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<!-- Begin Page Content -->
                <div class="container-fluid">

                    <!-- Page Heading -->
                    <h1 class="h3 mb-2 text-gray-800">Ver Pacientes</h1>

                    <!-- DataTales Example -->
                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Pacientes</h6>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                                    <thead>
                                        <tr>
                                            <th>Id</th>
                                            <th>Nombre</th>
                                            <th>Apellido</th>
                                            <th>Dni</th>
                                            <th>Fecha de Nacimiento</th>
                                            <th>Telefono</th>
                                            <th>Direccion</th>  
                                            <th>Tiene Obra Social</th>  
                                            <th>Tipo de Sangre</th> 
                                            <th style="width: 210px;" >Accion</th>
                                        </tr>
                                    </thead>
                                    <tfoot>
                                        <tr>
                                            <th>Id</th>
                                            <th>Nombre</th>
                                            <th>Apellido</th>
                                            <th>Dni</th>
                                            <th>Fecha de Nacimiento</th>
                                            <th>Telefono</th>
                                            <th>Direccion</th>  
                                            <th>Tiene Obra Social</th>  
                                            <th>Tipo de Sangre</th> 
                                            <th style="width: 210px;" >Accion</th>
                                        </tr>
                                    </tfoot>
                                    
                                    <%
                                        List<Paciente> listaPacientes = (List) request.getSession().getAttribute("listaPacientes");
                                    %>
                                    
                                    <tbody>
                                        <% for (Paciente paciente : listaPacientes) { %>
                                        <tr>
                                            <td><%= paciente.getId() %></td>
                                            <td><%= paciente.getNombre() %></td>
                                            <td><%= paciente.getApellido() %></td>
                                            <td><%= paciente.getDni() %></td>
                                            <td><%= paciente.getFechaNacimiento() %></td>
                                            <td><%= paciente.getTelefono() %></td>
                                            <td><%= paciente.getDireccion() %></td>
                                            <td><%= paciente.isTieneOS() %></td>
                                            <td><%= paciente.getTipoSangre() %></td>
                                            <td style="display: flex; width: 230px;">
                                                <form name="eliminar" action="SvEliminarPaciente" method="POST">
                                                    <button type="submit" class="btn btn-primary btn-user btn-block" style="background-color: red; margin-right: 5px;"> 
                                                        <i class="fas fa-trash-alt"></i> Eliminar
                                                    </button>
                                                    <input type="hidden" name="id" value="<%=paciente.getId()%>"></input>
                                                </form>
                                                <form name="editar" action="SvEditarPaciente" method="GET">
                                                    <button type="submit" class="btn btn-primary btn-user btn-block" style="margin-left: 5px;"> 
                                                        <i class="fas fa-pencil-alt"></i> Editar
                                                    </button>
                                                    <input type="hidden" name="id" value="<%=paciente.getId()%>"></input>
                                                </form>
                                            </td>
                                        </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                </div>
                <!-- /.container-fluid -->


<%@include file="components/bodyfinal.jsp"%>
