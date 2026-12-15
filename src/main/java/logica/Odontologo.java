package logica;

import jakarta.persistence.Entity;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import java.io.Serializable;
import java.time.LocalDate;
import java.util.List;

@Entity
public class Odontologo extends Persona implements Serializable {
    
    //private int idOdontologo;
    private String especialidad;
    @OneToOne
    private Usuario usu;
    @OneToOne
    private Horario horario;
    @OneToMany(mappedBy="Odontologo")
    private List<Turno> listaTurnos;

    public Odontologo() {
    }

    public Odontologo(String especialidad, Usuario usu, Horario horario, List<Turno> listaTurnos) {
        this.especialidad = especialidad;
        this.usu = usu;
        this.horario = horario;
        this.listaTurnos = listaTurnos;
    }

    public Odontologo(String especialidad, Usuario usu, Horario horario, List<Turno> listaTurnos, int id, String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento) {
        super(id, dni, nombre, apellido, telefono, direccion, fechaNacimiento);
        this.especialidad = especialidad;
        this.usu = usu;
        this.horario = horario;
        this.listaTurnos = listaTurnos;
    }

    
    public String getEspecialidad() {
        return especialidad;
    }

    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }

    public Usuario getUsu() {
        return usu;
    }

    public void setUsu(Usuario usu) {
        this.usu = usu;
    }

    public Horario getHorario() {
        return horario;
    }

    public void setHorario(Horario horario) {
        this.horario = horario;
    }

    public List<Turno> getListaTurnos() {
        return listaTurnos;
    }

    public void setListaTurnos(List<Turno> listaTurnos) {
        this.listaTurnos = listaTurnos;
    }
    
    
}
