<%@page import="logica.Paciente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<h1>Edicion de Pacientes</h1>

<% Paciente paciente = (Paciente) request.getSession().getAttribute("pacienteEditar"); %>

<form class="user" action="SvEditarPaciente" method="POST">
                                <div class="form-group col">
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="dni" name="dni"
                                            placeholder="Dni" value="<%= paciente.getDni()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="nombre" name="nombre"
                                            placeholder="Nombre" value="<%= paciente.getNombre()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="apellido" name="apellido"
                                            placeholder="Apellido" value="<%= paciente.getApellido()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="telefono" name="telefono"
                                            placeholder="Telefono" value="<%= paciente.getTelefono()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="direccion" name="direccion"
                                            placeholder="Direccion" value="<%= paciente.getDireccion()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="date" class="form-control form-control-user" id="fechaNac" name="fechaNac"
                                            placeholder="Fecha de Nacimiento" value="<%= paciente.getFechaNacimiento()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <select id="obraSocial" name="obraSocial" class="form-control">
                                            <option value="">-- Seleccioná una opcion --</option>
                                            <option value="Si">Si</option>
                                            <option value="No">No</option>
                                        </select>
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="tipoSangre" name="tipoSangre"
                                            placeholder="Tipo de Sangre" value="<%= paciente.getTipoSangre()%>">
                                    </div>
                                </div>
                                
                                <button class="btn btn-primary btn-user btn-block" type="submit">
                                    Guardar Modificacion
                                </button>
                                
</form>

<%@include file="components/bodyfinal.jsp"%>

