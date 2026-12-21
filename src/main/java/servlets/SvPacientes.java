package servlets;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import logica.ControladoraLogica;
import logica.Paciente;

@WebServlet(name = "SvPacientes", urlPatterns = {"/SvPacientes"})
public class SvPacientes extends HttpServlet {
    
    ControladoraLogica control = new ControladoraLogica();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Paciente> listaPacientes = new ArrayList<Paciente>();
        listaPacientes = control.traerPacientes();
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("listaPacientes", listaPacientes);
        
        response.sendRedirect("verPacientes.jsp");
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
        String tieneOSTexto = request.getParameter("obraSocial");
        boolean tieneOS = Boolean.parseBoolean(tieneOSTexto);
        String tipoSangre = request.getParameter("tipoSangre");              
        
        int edad = control.calcularEdad(fechaNacimiento);
        if (edad < 18) {
            Paciente paciente = new Paciente();
            paciente.setDni(dni);
            paciente.setNombre(nombre);
            paciente.setApellido(apellido);
            paciente.setTelefono(telefono);
            paciente.setDireccion(direccion);
            paciente.setFechaNacimiento(fechaNacimiento);
            paciente.setTieneOS(tieneOS);
            paciente.setTipoSangre(tipoSangre);
            
            HttpSession misesion = request.getSession();
            misesion.setAttribute("pacienteMenor", paciente);
            
            response.sendRedirect("altaResponsable.jsp");
            
        } else { 
            control.crearPaciente(dni, nombre, apellido, telefono, direccion, fechaNacimiento, tieneOS, tipoSangre);
            response.sendRedirect("index.jsp"); 
        }
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
