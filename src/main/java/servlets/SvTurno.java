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
import logica.Odontologo;
import logica.Paciente;
import logica.Turno;

@WebServlet(name = "SvTurno", urlPatterns = {"/SvTurno"})
public class SvTurno extends HttpServlet {

    ControladoraLogica control = new ControladoraLogica();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Turno> listaTurnos = new ArrayList<Turno>();
        listaTurnos = control.traerTurnos();
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("listaTurnos", listaTurnos);
        
        response.sendRedirect("verTurnos.jsp");
        
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String fechaTexto = request.getParameter("fecha");
        LocalDate fecha = LocalDate.parse(fechaTexto);
        String hora = request.getParameter("hora");
        String afeccion = request.getParameter("afeccion");
        int odontoId = Integer.parseInt(request.getParameter("odontologo"));
        int pacienteId = Integer.parseInt(request.getParameter("paciente"));
        
        Odontologo odonto = control.traerOdontologo(odontoId);
        Paciente paciente = control.traerPaciente(pacienteId);
        
        control.crearTurno(fecha, hora, afeccion, odonto, paciente);
        
        response.sendRedirect("index.jsp");
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
