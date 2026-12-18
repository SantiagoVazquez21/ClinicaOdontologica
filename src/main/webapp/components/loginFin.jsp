<%@page contentType="text/html" pageEncoding="UTF-8"%>
                <form class="formulario" action="SvLogin" method="POST">
                    <div class="form-group">
                        <label for="usuario">Usuario</label>
                        <input type="text" class="form-control" id="usuario" name="usuario"
                               autocomplete="username" required autofocus>
                    </div>
                    <div class="form-group">
                        <label for="contrasenia">Contraseña</label>
                        <input type="password" class="form-control" id="contrasenia" name="contrasenia"
                               autocomplete="current-password" required>
                    </div>
                    <button class="btn btn-primary btn-block mt-4" type="submit">
                        Ingresar <i class="fas fa-arrow-right ml-1"></i>
                    </button>
                </form>
            </div>

        </div>
    </main>
</body>
</html>
