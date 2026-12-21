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
import logica.Horario;
import logica.Odontologo;
import logica.Usuario;

@WebServlet(name = "SvOdontologos", urlPatterns = {"/SvOdontologos"})
public class SvOdontologos extends HttpServlet {

    ControladoraLogica control = new ControladoraLogica();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Odontologo> listaOdontologos = new ArrayList<Odontologo>();
        
        listaOdontologos = control.traerOdontologos();
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("listaOdontologos", listaOdontologos);
        
        response.sendRedirect("verOdontologos.jsp");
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
        String horarioInicio = request.getParameter("horarioInicio");
        String horarioFin = request.getParameter("horarioFin");
        int idUsuario = Integer.parseInt(request.getParameter("usuario"));
        Usuario usuario = control.traerUsuario(idUsuario);
        
        Horario horario = control.crearHorario(horarioInicio, horarioFin);
        
        
        control.crearOdontologo(dni, nombre, apellido, telefono, direccion, fechaNacimiento, especialidad, horario, usuario);
        
        response.sendRedirect("index.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
