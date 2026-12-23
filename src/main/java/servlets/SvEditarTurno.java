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
import logica.Paciente;
import logica.Turno;

@WebServlet(name = "SvEditarTurno", urlPatterns = {"/SvEditarTurno"})
public class SvEditarTurno extends HttpServlet {

    ControladoraLogica control = new ControladoraLogica();
    
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int id = Integer.parseInt(request.getParameter("id"));
        Turno turno = control.traerTurno(id);
        
        HttpSession misesion = request.getSession();
        misesion.setAttribute("editarTurno", turno);
        
        response.sendRedirect("editarTurno.jsp");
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
        
        Turno turno = (Turno) request.getSession().getAttribute("editarTurno");
        turno.setOdontologo(odonto);
        turno.setPaciente(paciente);
        turno.setAfeccion(afeccion);
        turno.setFechaTurno(fecha);
        turno.setHoraTurno(hora);
        
        control.editarTurno(turno);
        
        response.sendRedirect("SvTurno");
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
