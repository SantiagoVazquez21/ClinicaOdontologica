package logica;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import persistencia.ControladoraPersistencia;

public class ControladoraLogica {

    public ControladoraLogica() {
    }
    
    ControladoraPersistencia controlPersis = new ControladoraPersistencia();

    public void crearUsuario(String nombreUsuario, String contrasenia, String rol) {
        
        Usuario usu = new Usuario();
        usu.setNombreUsu(nombreUsuario);
        usu.setContrasenia(contrasenia);
        usu.setRol(rol);
        
        controlPersis.crearUsuario(usu);
    }

    public List<Usuario> traerUsuarios() {
        
        return controlPersis.traerUsuarios();
        
    }

    public void eliminarUsuario(int id) {
        
        controlPersis.eliminarUsuario(id);
    }

    public Usuario traerUsuario(int id) {
        return controlPersis.traerUsuario(id);
    }

    public void editarUsuario(Usuario usu) {
        controlPersis.editarUsuario(usu);
    }

    public void crearOdontologo(String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento, String especialidad, Horario horario, Usuario usuario) {
        
        Odontologo odonto = new Odontologo();
        odonto.setDni(dni);
        odonto.setNombre(nombre);
        odonto.setApellido(apellido);
        odonto.setTelefono(telefono);
        odonto.setDireccion(direccion);
        odonto.setFechaNacimiento(fechaNacimiento);
        odonto.setEspecialidad(especialidad);
        odonto.setHorario(horario);
        odonto.setUsu(usuario);
        
        controlPersis.crearOdontologo(odonto);
        
    }

    public List<Odontologo> traerOdontologos() {
        return controlPersis.traerOdontologos();
    }

    public void eliminarOdontologo(int id) {
        controlPersis.eliminarOdontologo(id);
    }

    public Odontologo traerOdontologo(int id) {
       return controlPersis.traerOdontologo(id);
    }

    public void editarOdontologo(Odontologo odonto) {
        controlPersis.editarOdontologo(odonto);
    }

    public void crearPaciente(String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento, boolean tieneOS, String tipoSangre) {
        
        Paciente paciente = new Paciente();
        paciente.setDni(dni);
        paciente.setNombre(nombre);
        paciente.setApellido(apellido);
        paciente.setTelefono(telefono);
        paciente.setDireccion(direccion);
        paciente.setFechaNacimiento(fechaNacimiento);
        paciente.setTieneOS(tieneOS);
        paciente.setTipoSangre(tipoSangre);
        
        controlPersis.crearPaciente(paciente);
    }

    public List<Paciente> traerPacientes() {
        return controlPersis.traerPacientes();
    }

    public void eliminarPaciente(int id) {
        controlPersis.eliminarPaciente(id);
    }

    public Paciente traerPaciente(int id) {
        return controlPersis.traerPaciente(id);
    }

    public void editarPaciente(Paciente paciente) {
        controlPersis.editarPaciente(paciente);
    }

    public boolean comprobarIngreso(String usuario, String contrasenia) {
        
        boolean ingreso = false;
        
        List<Usuario> listaUsuarios = new ArrayList<Usuario>();
        listaUsuarios = controlPersis.traerUsuarios();
        
        for (Usuario usu : listaUsuarios) {
            if (usu.getNombreUsu().equals(usuario)) {
                if (usu.getContrasenia().equals(contrasenia)) {
                    ingreso = true;
                } else {
                    ingreso = false;
                }
            }
        } return ingreso;
        
    }

    public int calcularEdad(LocalDate fechaNacimiento) {
      
        int anio = fechaNacimiento.getYear();
        int mes = fechaNacimiento.getMonthValue();
        int dia = fechaNacimiento.getDayOfMonth();
        int edad = LocalDate.now().getYear() - anio;
        
        if (edad != 18) {
            return edad;
        } else {
            if (LocalDate.now().getMonthValue() - mes != 0) {
                if (LocalDate.now().getMonthValue() - mes < 0) {
                    edad = 17;
                    return edad;
                } else {
                    edad = 18;
                    return edad;
                }
            } else {
                if (LocalDate.now().getDayOfMonth() - dia < 0) {
                    edad = 17;
                    return edad;
                } else { return edad; }
            }
        }
    }

    public Responsable crearResponsable(String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento) {
        Responsable responsable = new Responsable();
        responsable.setDni(dni);
        responsable.setNombre(nombre);
        responsable.setApellido(apellido);
        responsable.setTelefono(telefono);
        responsable.setDireccion(direccion);
        responsable.setFechaNacimiento(fechaNacimiento);
        
        controlPersis.crearResponsable(responsable);
        return responsable;
    }

    public void crearPacienteMenor(Paciente paciente) {
        controlPersis.crearPaciente(paciente);
    }

    public Horario crearHorario(String horarioInicio, String horarioFin) {
        Horario horario = new Horario();
        horario.setHorarioInicio(horarioInicio);
        horario.setHorarioFin(horarioFin);
        
        controlPersis.crearHorario(horario);
        return horario;
    }

    public void crearTurno(LocalDate fecha, String hora, String afeccion, Odontologo odonto, Paciente paciente) {
        Turno turno = new Turno();
        turno.setFechaTurno(fecha);
        turno.setHoraTurno(hora);
        turno.setAfeccion(afeccion);
        turno.setOdontologo(odonto);
        turno.setPaciente(paciente);
        
        controlPersis.crearTurno(turno);
    }

    public void eliminarTurno(int id) {
        controlPersis.eliminarTurno(id);
    }

    public Turno traerTurno(int id) {
        return controlPersis.traerTurno(id);
    }

    public List<Turno> traerTurnos() {
        return controlPersis.traerTurnos();
    }

    public String traerRolUsuario(String usuario, String contrasenia) {
        
        List<Usuario> listaUsuarios = new ArrayList<Usuario>();
        listaUsuarios = controlPersis.traerUsuarios();
        
        String rol= "";
        
        for (Usuario usu : listaUsuarios) {
            if (usu.getNombreUsu().equals(usuario)) {
                if (usu.getContrasenia().equals(contrasenia)) {
                   rol = usu.getRol();
                }
            }
        } return rol;
    }

    public List<Usuario> traerUsuariosOdontologos() {
        List<Usuario> listaUsuarios = controlPersis.traerUsuarios();
        
        List<Usuario> listaUsuariosOdontologos = new ArrayList<Usuario>();
        for (Usuario usu : listaUsuarios) {
            if (!usu.getRol().equals("Admin") && !usu.getRol().equals("Secretario")) {
                listaUsuariosOdontologos.add(usu);
            }
        } return listaUsuariosOdontologos;
    }

    public List<Usuario> traerUsuariosSecretarios() {
        List<Usuario> listaUsuarios = controlPersis.traerUsuarios();
        
        List<Usuario> listaUsuariosSecretarios = new ArrayList<Usuario>();
        for (Usuario usu : listaUsuarios) {
            if (!usu.getRol().equals("Admin") && !usu.getRol().equals("Odontologo")) {
                listaUsuariosSecretarios.add(usu);
            }
        } return listaUsuariosSecretarios;
    }

    public void crearSecretario(String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento, String sector, Usuario usuario) {
        
        Secretario secre = new Secretario();
        secre.setDni(dni);
        secre.setNombre(nombre);
        secre.setApellido(apellido);
        secre.setTelefono(telefono);
        secre.setDireccion(direccion);
        secre.setFechaNacimiento(fechaNacimiento);
        secre.setSector(sector);
        secre.setUsu(usuario);
        
        controlPersis.crearSecretario(secre);
    }

    public List<Secretario> traerSecretarios() {
        return controlPersis.traerSecretarios();
    }

    public void eliminarSecretario(int id) {
        controlPersis.eliminarSecretario(id);
    }

    public Secretario traerSecretario(int id) {
        return controlPersis.traerSecretario(id);
    }

    public void editarSecretario(Secretario secre) {
        controlPersis.editarSecretario(secre);
    }

    public void editarTurno(Turno turno) {
        controlPersis.editarTurno(turno);
    }

}
