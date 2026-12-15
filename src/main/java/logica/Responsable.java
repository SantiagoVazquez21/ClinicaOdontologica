package logica;

import jakarta.persistence.Entity;
import java.time.LocalDate;

@Entity
public class Responsable extends Persona {
    
    //private int idResponsable;
    private String tipoResponsable;

    public Responsable() {
    }

    public Responsable(String tipoResponsable) {
        this.tipoResponsable = tipoResponsable;
    }

    public Responsable(String tipoResponsable, int id, String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento) {
        super(id, dni, nombre, apellido, telefono, direccion, fechaNacimiento);
        this.tipoResponsable = tipoResponsable;
    }

    public String getTipoResponsable() {
        return tipoResponsable;
    }

    public void setTipoResponsable(String tipoResponsable) {
        this.tipoResponsable = tipoResponsable;
    }
    
}
