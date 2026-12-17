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
import logica.Odontologo;

@WebServlet(name = "SvEditarOdontologo", urlPatterns = {"/SvEditarOdontologo"})
public class SvEditarOdontologo extends HttpServlet {
    
    ControladoraLogica control = new ControladoraLogica();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));   
        Odontologo odonto = control.traerOdontologo(id);
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("odontoEditar", odonto);
        
        response.sendRedirect("editarOdontologo.jsp");
        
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
        String especialidad = request.getParameter("especialidad");
        
        Odontologo odonto = (Odontologo) request.getSession().getAttribute("odontoEditar");
        odonto.setDni(dni);
        odonto.setNombre(nombre);
        odonto.setApellido(apellido);
        odonto.setTelefono(telefono);
        odonto.setDireccion(direccion);
        odonto.setFechaNacimiento(fechaNacimiento);
        odonto.setEspecialidad(especialidad);
        
        control.editarOdontologo(odonto);
        
        response.sendRedirect("SvOdontologos");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
