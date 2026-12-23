<%@page contentType="text/html" pageEncoding="UTF-8"%>
<body id="page-top">

    <!-- Validacion Sesion -->
    <% HttpSession misesion = request.getSession();
        String usuario = (String) request.getSession().getAttribute("usuario");
        String rol = (String) request.getSession().getAttribute("rol");
        
        
        if (usuario == null) {
            response.sendRedirect("sinLogin.jsp");
        }
    %>

    <div id="wrapper">

        <!-- Menú lateral -->
        <ul class="navbar-nav bg-gradient-primary sidebar sidebar-dark accordion" id="accordionSidebar">

            <a class="sidebar-brand d-flex align-items-center justify-content-center" href="index.jsp">
                <div class="sidebar-brand-icon">
                    <i class="fas fa-tooth"></i>
                </div>
                <div class="sidebar-brand-text mx-2">Clínica</div>
            </a>

            <hr class="sidebar-divider my-0">

            <li class="nav-item">
                <a class="nav-link" href="index.jsp" data-paginas="index.jsp">
                    <i class="fas fa-fw fa-home"></i>
                    <span>Inicio</span>
                </a>
            </li>
            
            <% if (rol.equals("Admin")) { %>
            
            <hr class="sidebar-divider">

            <div class="sidebar-heading">Odontólogos</div>
            <li class="nav-item">
                <a class="nav-link" href="SvOdontologos" data-paginas="verOdontologos.jsp editarOdontologo.jsp">
                    <i class="fas fa-fw fa-user-md"></i>
                    <span>Listado</span>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="SvCargaUsuarioOdontologos" data-paginas="altaOdontologo.jsp">
                    <i class="fas fa-fw fa-plus"></i>
                    <span>Nuevo odontólogo</span>
                </a>
            </li>
            
            <% } %>
            <% if (rol.equals("Admin")) { %>
            
            <hr class="sidebar-divider">

            <div class="sidebar-heading">Secretarios</div>
            <li class="nav-item">
                <a class="nav-link" href="SvSecretario" data-paginas="verSecretarios.jsp editarSecretario.jsp">
                    <i class="fas fa-fw fa-user-tie"></i>
                    <span>Listado</span>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="SvCargaUsuarioSecretarios" data-paginas="altaSecretario.jsp">
                    <i class="fas fa-fw fa-plus"></i>
                    <span>Nuevo secretario</span>
                </a>
            </li>
            
            <% } %>  
            <% if (rol.equals("Admin") || rol.equals("Secretario")) { %>
            
            <hr class="sidebar-divider">

            <div class="sidebar-heading">Pacientes</div>
            <li class="nav-item">
                <a class="nav-link" href="SvPacientes" data-paginas="verPacientes.jsp editarPaciente.jsp">
                    <i class="fas fa-fw fa-users"></i>
                    <span>Listado</span>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="altaPacientes.jsp" data-paginas="altaPacientes.jsp">
                    <i class="fas fa-fw fa-plus"></i>
                    <span>Nuevo paciente</span>
                </a>
            </li>
            
            <% } %>            
            <% if (rol.equals("Admin")) { %>
            
            <hr class="sidebar-divider">

            <div class="sidebar-heading">Usuarios</div>
            <li class="nav-item">
                <a class="nav-link" href="SvUsuarios" data-paginas="verUsuarios.jsp editarUsuario.jsp">
                    <i class="fas fa-fw fa-user-cog"></i>
                    <span>Listado</span>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="altaUsuario.jsp" data-paginas="altaUsuario.jsp">
                    <i class="fas fa-fw fa-plus"></i>
                    <span>Nuevo usuario</span>
                </a>
            </li>
            
            <% } %>          
            <% if (rol.equals("Admin") || rol.equals("Secretario") || rol.equals("Odontologo")) { %>
            
            <hr class="sidebar-divider">

            <div class="sidebar-heading">Turnos</div>
            <li class="nav-item">
                <a class="nav-link" href="SvTurno" data-paginas="verTurnos.jsp editarTurno.jsp">
                    <i class="fas fa-fw fa-calendar-check"></i>
                    <span>Listado</span>
                </a>
            </li>
            
            <% } %>           
            <% if (rol.equals("Admin") || rol.equals("Secretario")) { %>
            
            <li class="nav-item">
                <a class="nav-link" href="altaTurno.jsp" data-paginas="altaTurno.jsp">
                    <i class="fas fa-fw fa-plus"></i>
                    <span>Nuevo turno</span>
                </a>
            </li>
            
            <% } %>
            
            <hr class="sidebar-divider d-none d-md-block">

            <!-- Botón para achicar el menú (escritorio) -->
            <div class="text-center d-none d-md-inline">
                <button class="rounded-circle border-0" id="sidebarToggle" title="Achicar menú"></button>
            </div>
        </ul>

        <div id="content-wrapper" class="d-flex flex-column">
            <div id="content">

                <!-- Barra superior -->
                <nav class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top">

                    <!-- Botón del menú en celular -->
                    <button id="sidebarToggleTop" class="btn btn-link d-md-none rounded-circle mr-3" title="Menú">
                        <i class="fa fa-bars"></i>
                    </button>

                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item dropdown no-arrow">
                            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                               data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                <span class="mr-2 d-none d-lg-inline nombre-usuario"><%= request.getSession().getAttribute("usuario") %></span>
                                <span class="avatar"><i class="fas fa-user"></i></span>
                            </a>
                            <div class="dropdown-menu dropdown-menu-right shadow animated--grow-in" aria-labelledby="userDropdown">
                                <a class="dropdown-item" href="#" data-toggle="modal" data-target="#logoutModal">
                                    <i class="fas fa-sign-out-alt fa-sm fa-fw mr-2 text-gray-400"></i>
                                    Cerrar sesión
                                </a>
                            </div>
                        </li>
                    </ul>
                </nav>

                <!-- Contenido de cada página -->
                <div class="container-fluid">
