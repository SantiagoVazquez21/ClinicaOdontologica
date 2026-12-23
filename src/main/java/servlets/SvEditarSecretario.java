package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDate;
import logica.ControladoraLogica;
import logica.Secretario;

@WebServlet(name = "SvEditarSecretario", urlPatterns = {"/SvEditarSecretario"})
public class SvEditarSecretario extends HttpServlet {
    
    ControladoraLogica control = new ControladoraLogica();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        
        Secretario secretario = control.traerSecretario(id);
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("editarSecretario", secretario);
        
        response.sendRedirect("editarSecretario.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String dni = request.getParameter("dni");
        String nombre = request.getParameter("nombre");
        String apellido = request.getParameter("apellido");
        String telefono = request.getParameter("telefono");
        String direccion = request.getParameter("direccion");
        String fechaNacimientoTexto = request.getParameter("fechaNac");
        LocalDate fechaNacimiento = LocalDate.parse(fechaNacimientoTexto);
        String sector = request.getParameter("sector");
        
        Secretario secre = (Secretario) request.getSession().getAttribute("editarSecretario");
        secre.setDni(dni);
        secre.setNombre(nombre);
        secre.setApellido(apellido);
        secre.setTelefono(telefono);
        secre.setDireccion(direccion);
        secre.setFechaNacimiento(fechaNacimiento);
        secre.setSector(sector);
        
        control.editarSecretario(secre);
        
        response.sendRedirect("SvSecretario");
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
