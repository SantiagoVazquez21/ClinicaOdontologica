package logica;

import jakarta.persistence.Entity;
import jakarta.persistence.OneToOne;
import java.time.LocalDate;

@Entity
public class Secretario extends Persona {
    
    //private int idSecretario;
    private String sector;
    @OneToOne
    private Usuario usu;

    public Secretario() {
    }

    public Secretario(String sector, Usuario usu) {
        this.sector = sector;
        this.usu = usu;
    }

    public Secretario(String sector, Usuario usu, int id, String dni, String nombre, String apellido, String telefono, String direccion, LocalDate fechaNacimiento) {
        super(id, dni, nombre, apellido, telefono, direccion, fechaNacimiento);
        this.sector = sector;
        this.usu = usu;
    }

    public String getSector() {
        return sector;
    }

    public void setSector(String sector) {
        this.sector = sector;
    }

    public Usuario getUsu() {
        return usu;
    }

    public void setUsu(Usuario usu) {
        this.usu = usu;
    }
    
    
}
