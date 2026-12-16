<%@page import="logica.Usuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<h1>Edicion de Usuarios</h1>

<% Usuario usu = (Usuario) request.getSession().getAttribute("usuarioEditar"); %>

<form class="user" action="SvEditarUsuario" method="POST">
                                <div class="form-group col">
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="nombreusu" name="nombreusu"
                                            placeholder="Nombre Usuario" value="<%= usu.getNombreUsu()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="password" class="form-control form-control-user" id="contrasenia" name="contrasenia"
                                            placeholder="Contrasenia" value="<%= usu.getContrasenia()%>">
                                    </div>
                                    <div class="col-sm-6 mb-3">
                                        <input type="text" class="form-control form-control-user" id="rol" name="rol"
                                            placeholder="Rol" value="<%= usu.getRol()%>">
                                    </div>
                                </div>
                                
                                <button class="btn btn-primary btn-user btn-block" type="submit">
                                    Guardar Modificacion
                                </button>
                                
</form>

<%@include file="components/bodyfinal.jsp"%>
