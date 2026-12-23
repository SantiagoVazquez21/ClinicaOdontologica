package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import logica.ControladoraLogica;

@WebServlet(name = "SvLogin", urlPatterns = {"/SvLogin"})
public class SvLogin extends HttpServlet {
    
    ControladoraLogica control = new ControladoraLogica();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String usuario = request.getParameter("usuario");
        String contrasenia = request.getParameter("contrasenia");
        
        boolean validacion;
        validacion = control.comprobarIngreso(usuario, contrasenia);
        
        String rol = control.traerRolUsuario(usuario, contrasenia);
        
        if (validacion == true) {
            HttpSession misesion = request.getSession();
            misesion.setAttribute("usuario", usuario);
            misesion.setAttribute("rol", rol);          
            
            response.sendRedirect("index.jsp");
        } else { response.sendRedirect("loginError.jsp"); }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
