<%@page contentType="text/html" pageEncoding="UTF-8"%>
                </div>
                <!-- Fin del contenido de cada página -->

            </div>

            <footer class="sticky-footer">
                <div class="container my-auto">
                    <div class="copyright text-center my-auto">
                        <span>&copy; 2026 Clínica Odontológica</span>
                    </div>
                </div>
            </footer>

        </div>
    </div>

    <!-- Botón para volver arriba -->
    <a class="scroll-to-top rounded" href="#page-top" title="Volver arriba">
        <i class="fas fa-angle-up"></i>
    </a>

    <!-- Ventana para confirmar el cierre de sesión -->
    <div class="modal fade" id="logoutModal" tabindex="-1" role="dialog" aria-labelledby="tituloCerrarSesion" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="tituloCerrarSesion">¿Querés cerrar sesión?</h5>
                    <button class="close" type="button" data-dismiss="modal" aria-label="Cerrar">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">Vas a volver a la pantalla de ingreso.</div>
                <div class="modal-footer">
                    <button class="btn btn-light" type="button" data-dismiss="modal">Cancelar</button>
                    <a class="btn btn-primary" href="login.jsp">Cerrar sesión</a>
                </div>
            </div>
        </div>
    </div>

    <!-- Scripts: jQuery y Bootstrap, plantilla, tablas y los nuestros -->
    <script src="vendor/jquery/jquery.min.js"></script>
    <script src="vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="vendor/jquery-easing/jquery.easing.min.js"></script>
    <script src="js/sb-admin-2.min.js"></script>
    <script src="vendor/datatables/jquery.dataTables.min.js"></script>
    <script src="vendor/datatables/dataTables.bootstrap4.min.js"></script>
    <script src="js/clinica.js"></script>

</body>
</html>
