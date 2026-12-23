<%@page import="logica.Turno"%>
<%@page import="logica.Paciente"%>
<%@page import="logica.ControladoraLogica"%>
<%@page import="java.util.ArrayList"%>
<%@page import="logica.Odontologo"%>
<%@page import="logica.Horario"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/header.jsp"%>
<%@include file="components/bodyprimeraparte.jsp"%>

<% 
    Turno turno = (Turno) request.getSession().getAttribute("editarTurno");
    ControladoraLogica control = new ControladoraLogica();
    List<Odontologo> listaOdontologos = control.traerOdontologos();
    List<Paciente> listaPacientes = control.traerPacientes();    
%>

<div class="encabezado-pagina">
    <div>
        <h1>Editar turno</h1>
        <p>Modificá los datos y guardá los cambios</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvEditarTurno" method="POST">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="odontologo">Odontólogo</label>
                    <select id="odontologo" name="odontologo" class="custom-select" required>
                        <% for (Odontologo odonto : listaOdontologos) {
                               Horario horario = odonto.getHorario();
                               String inicio = (horario != null) ? horario.getHorarioInicio() : "";
                               String fin = (horario != null) ? horario.getHorarioFin() : "";
                        %>
                        <option value="<%=odonto.getId()%>" data-inicio="<%=inicio%>" data-fin="<%=fin%>" <%=odonto.getId() == turno.getOdontologo().getId() ? "selected" : ""%>><%=odonto.getNombreCompleto()%></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="paciente">Paciente</label>
                    <select id="paciente" name="paciente" class="custom-select" required>
                        <% for (Paciente paciente : listaPacientes) { %>
                        <option value="<%=paciente.getId()%>" <%=paciente.getId() == turno.getPaciente().getId() ? "selected" : ""%>><%=paciente.getNombreCompleto()%></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="fecha">Fecha</label>
                    <input type="date" class="form-control" id="fecha" name="fecha" value="<%=turno.getFechaTurno()%>" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="hora">Hora</label>
                    <input type="time" class="form-control" id="hora" name="hora" value="<%=turno.getHoraTurno()%>" required>
                    <small id="horaAyuda" class="form-text text-muted"></small>
                </div>
                <div class="form-group col-md-6">
                    <label for="afeccion">Afección</label>
                    <input type="text" class="form-control" id="afeccion" name="afeccion" value="<%=turno.getAfeccion()%>" required>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="SvTurno" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar cambios</button>
            </div>
        </form>
    </div>
</div>

<script>
    // Este código corre en el NAVEGADOR, después de que el servidor ya mandó la página.
    // El servidor dejó el horario de cada odontólogo en los data-inicio / data-fin de su <option>;
    // acá solo los leemos y los copiamos al min / max del input de hora.
    const selectOdontologo = document.getElementById("odontologo");
    const inputHora = document.getElementById("hora");
    const ayudaHora = document.getElementById("horaAyuda");

    // Copia el horario del odontólogo elegido al min / max de la hora
    function aplicarHorario() {
        const opcion = selectOdontologo.options[selectOdontologo.selectedIndex];
        const inicio = opcion.dataset.inicio;   // lee data-inicio
        const fin = opcion.dataset.fin;         // lee data-fin

        if (inicio && fin) {
            inputHora.min = inicio;
            inputHora.max = fin;
            ayudaHora.textContent = "Atiende de " + inicio + " a " + fin + ".";
        } else {
            // Odontólogo sin horario cargado: no hay rango que aplicar
            inputHora.removeAttribute("min");
            inputHora.removeAttribute("max");
            ayudaHora.textContent = "Este odontólogo no tiene horario cargado.";
        }
    }

    // Al abrir la página el turno ya tiene odontólogo: aplicamos su horario y dejamos la hora guardada
    aplicarHorario();

    // "change" se dispara cada vez que el usuario elige otra opción del select
    selectOdontologo.addEventListener("change", function () {
        inputHora.value = "";   // la hora elegida antes puede no servir para el nuevo odontólogo
        aplicarHorario();
    });
</script>

<%@include file="components/bodyfinal.jsp"%>
