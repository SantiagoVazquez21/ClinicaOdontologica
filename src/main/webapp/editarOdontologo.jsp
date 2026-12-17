<%@page import="logica.Odontologo"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<h1>Edicion de Odontologos</h1>

<% Odontologo odonto = (Odontologo) request.getSession().getAttribute("odontoEditar"); %>

<form class="user" action="SvEditarOdontologo" method="POST">
                                <div class="form-group col">
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="dni" name="dni"
                                            placeholder="Dni" value="<%= odonto.getDni()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="nombre" name="nombre"
                                            placeholder="Nombre" value="<%= odonto.getNombre()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="apellido" name="apellido"
                                            placeholder="Apellido" value="<%= odonto.getApellido()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="telefono" name="telefono"
                                            placeholder="Telefono" value="<%= odonto.getTelefono()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="direccion" name="direccion"
                                            placeholder="Direccion" value="<%= odonto.getDireccion()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="date" class="form-control form-control-user" id="fechaNac" name="fechaNac"
                                            placeholder="Fecha de Nacimiento" value="<%= odonto.getFechaNacimiento()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="especialidad" name="especialidad"
                                            placeholder="Especialidad" value="<%= odonto.getEspecialidad()%>">
                                    </div>
                                </div>
                                
                                <button class="btn btn-primary btn-user btn-block" type="submit">
                                    Guardar Modificacion
                                </button>
                                
</form>

<%@include file="components/bodyfinal.jsp"%>
