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
    ControladoraLogica control = new ControladoraLogica();
    List<Odontologo> listaOdontologos = control.traerOdontologos();
    List<Paciente> listaPacientes = control.traerPacientes();    
%>

<div class="encabezado-pagina">
    <div>
        <h1>Nuevo turno</h1>
        <p>Completá los datos del turno</p>
    </div>
</div>

<div class="card mb-4">
    <div class="card-body p-4">
        <form class="formulario" action="SvTurno" method="POST">
            <div class="form-row">
                <div class="form-group col-md-6">
                    <label for="odontologo">Odontólogo</label>
                    <select id="odontologo" name="odontologo" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <% for (Odontologo odonto : listaOdontologos) {
                               Horario horario = odonto.getHorario();
                               String inicio = (horario != null) ? horario.getHorarioInicio() : "";
                               String fin = (horario != null) ? horario.getHorarioFin() : "";
                        %>
                        <option value="<%=odonto.getId()%>" data-inicio="<%=inicio%>" data-fin="<%=fin%>"><%=odonto.getNombre() + " " + odonto.getApellido()%></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="paciente">Paciente</label>
                    <select id="paciente" name="paciente" class="custom-select" required>
                        <option value="">Seleccioná una opción</option>
                        <% for (Paciente paciente : listaPacientes) { %>
                        <option value="<%=paciente.getId()%>"><%=paciente.getNombre() + " " + paciente.getApellido()%></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group col-md-6">
                    <label for="fecha">Fecha</label>
                    <input type="date" class="form-control" id="fecha" name="fecha" required>
                </div>
                <div class="form-group col-md-6">
                    <label for="hora">Hora</label>
                    <input type="time" class="form-control" id="hora" name="hora" required disabled>
                    <small id="horaAyuda" class="form-text text-muted">Primero elegí un odontólogo.</small>
                </div>
                <div class="form-group col-md-6">
                    <label for="afeccion">Afección</label>
                    <input type="text" class="form-control" id="afeccion" name="afeccion" required>
                </div>
            </div>

            <div class="pie-formulario">
                <a href="index.jsp" class="btn btn-light">Cancelar</a>
                <button class="btn btn-primary" type="submit">Guardar turno</button>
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

    // "change" se dispara cada vez que el usuario elige otra opción del select
    selectOdontologo.addEventListener("change", function () {
        const opcion = selectOdontologo.options[selectOdontologo.selectedIndex];
        const inicio = opcion.dataset.inicio;   // lee data-inicio
        const fin = opcion.dataset.fin;         // lee data-fin

        inputHora.value = "";   // la hora elegida antes puede no servir para el nuevo odontólogo

        if (opcion.value === "") {
            // Volvió a "Seleccioná una opción": bloqueamos la hora otra vez
            inputHora.disabled = true;
            ayudaHora.textContent = "Primero elegí un odontólogo.";
            return;
        }

        inputHora.disabled = false;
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
    });
</script>

<%@include file="components/bodyfinal.jsp"%>
