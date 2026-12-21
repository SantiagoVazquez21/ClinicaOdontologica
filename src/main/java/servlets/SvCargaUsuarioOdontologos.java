package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import logica.ControladoraLogica;
import logica.Usuario;

@WebServlet(name = "SvCargaUsuarioOdontologos", urlPatterns = {"/SvCargaUsuarioOdontologos"})
public class SvCargaUsuarioOdontologos extends HttpServlet {
    
    ControladoraLogica control = new ControladoraLogica();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       
        List<Usuario> listaUsuariosOdontologos = control.traerUsuariosOdontologos();
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("listaUsuariosOdontologos", listaUsuariosOdontologos); 
        
        response.sendRedirect("altaOdontologo.jsp");    
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
