package persistencia;

import java.util.List;
import logica.Horario;
import logica.Odontologo;
import logica.Paciente;
import logica.Responsable;
import logica.Secretario;
import logica.Turno;
import logica.Usuario;
import persistencia.exceptions.NonexistentEntityException;

public class ControladoraPersistencia {

    public ControladoraPersistencia() {
    }
    
    HorarioJpaController horarioJpa = new HorarioJpaController();
    OdontologoJpaController odontologoJpa = new OdontologoJpaController();
    PacienteJpaController pacienteJpa = new PacienteJpaController();
    PersonaJpaController personaJpa = new PersonaJpaController();
    ResponsableJpaController responsableJpa = new ResponsableJpaController();
    SecretarioJpaController secretarioJpa = new SecretarioJpaController();
    TurnoJpaController turnoJpa = new TurnoJpaController();
    UsuarioJpaController usuarioJpa = new UsuarioJpaController();

    public void crearUsuario(Usuario usu) {
        usuarioJpa.create(usu);
    }

    public List<Usuario> traerUsuarios() {
        return usuarioJpa.findUsuarioEntities();
    }

    public void eliminarUsuario(int id) {
        try {
            usuarioJpa.destroy(id);
        } catch (NonexistentEntityException ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Usuario traerUsuario(int id) {
        return usuarioJpa.findUsuario(id);
    }

    public void editarUsuario(Usuario usu) {
        try {
            usuarioJpa.edit(usu);
        } catch (Exception ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void crearOdontologo(Odontologo odonto) {
        odontologoJpa.create(odonto);
    }

    public List<Odontologo> traerOdontologos() {
        return odontologoJpa.findOdontologoEntities();
    }

    public void eliminarOdontologo(int id) {
        try {
            odontologoJpa.destroy(id);
        } catch (NonexistentEntityException ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Odontologo traerOdontologo(int id) {
        return odontologoJpa.findOdontologo(id);
    }

    public void editarOdontologo(Odontologo odonto) {
        try {
            odontologoJpa.edit(odonto);
        } catch (Exception ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void crearPaciente(Paciente paciente) {
        pacienteJpa.create(paciente);
    }

    public List<Paciente> traerPacientes() {
       return pacienteJpa.findPacienteEntities();
    }

    public void eliminarPaciente(int id) {
        try {
            pacienteJpa.destroy(id);
        } catch (NonexistentEntityException ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Paciente traerPaciente(int id) {
        return pacienteJpa.findPaciente(id);
    }

    public void editarPaciente(Paciente paciente) {
        try {
            pacienteJpa.edit(paciente);
        } catch (Exception ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void crearResponsable(Responsable responsable) {
        responsableJpa.create(responsable);
    }

    public void crearHorario(Horario horario) {
        horarioJpa.create(horario);
    }

    public void crearTurno(Turno turno) {
        turnoJpa.create(turno);
    }

    public void eliminarTurno(int id) {
        try {
            turnoJpa.destroy(id);
        } catch (NonexistentEntityException ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Turno traerTurno(int id) {
        return turnoJpa.findTurno(id);
    }

    public List<Turno> traerTurnos() {
        return turnoJpa.findTurnoEntities();
    }

    public void crearSecretario(Secretario secre) {
        secretarioJpa.create(secre);
    }

    public List<Secretario> traerSecretarios() {
        return secretarioJpa.findSecretarioEntities();
    }

    public void eliminarSecretario(int id) {
        try {
            secretarioJpa.destroy(id);
        } catch (NonexistentEntityException ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Secretario traerSecretario(int id) {
        return secretarioJpa.findSecretario(id);
    }

    public void editarSecretario(Secretario secre) {
        try {
            secretarioJpa.edit(secre);
        } catch (Exception ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void editarTurno(Turno turno) {
        try {
            turnoJpa.edit(turno);
        } catch (Exception ex) {
            System.getLogger(ControladoraPersistencia.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

}
