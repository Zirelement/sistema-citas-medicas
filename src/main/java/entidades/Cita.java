package entidades;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Objects;

public class Cita {

	public static final String ESTADO_PROGRAMADA = "PROGRAMADA";
	public static final String ESTADO_ATENDIDA = "ATENDIDA";
	public static final String ESTADO_CANCELADA = "CANCELADA";
	public static final String ESTADO_REPROGRAMADA = "REPROGRAMADA";

	public static final LocalTime HORA_INICIO = LocalTime.of(8, 0);
	public static final LocalTime HORA_FIN = LocalTime.of(18, 0);

	private int idCita, idPaciente, idMedico;
	private LocalDate fecha;
	private LocalTime hora;
	private String estado, motivo;

	public Cita() {
		this.estado = ESTADO_PROGRAMADA;
	}

	public Cita(int idPaciente, int idMedico, LocalDate fecha, LocalTime hora, String motivo) {
		this();
		this.idPaciente = idPaciente;
		this.idMedico = idMedico;
		setFecha(fecha);
		setHora(hora);
		this.motivo = motivo;
	}

	public Cita(int idPaciente, int idMedico, LocalDate fecha, LocalTime hora, String estado, String motivo) {
		this.idPaciente = idPaciente;
		this.idMedico = idMedico;
		setFecha(fecha);
		setHora(hora);
		setEstado(estado);
		this.motivo = motivo;
	}

	public int getIdCita() {
		return idCita;
	}

	public void setIdCita(int idCita) {
		this.idCita = idCita;
	}

	public int getIdPaciente() {
		return idPaciente;
	}

	public void setIdPaciente(int idPaciente) {
		if (idPaciente <= 0) {
			throw new IllegalArgumentException("El ID del paciente debe ser mayor a 0");
		}
		this.idPaciente = idPaciente;
	}

	public int getIdMedico() {
		return idMedico;
	}

	public void setIdMedico(int idMedico) {
		if (idMedico <= 0) {
			throw new IllegalArgumentException("El ID del médico debe ser mayor a 0");
		}
		this.idMedico = idMedico;
	}

	public LocalDate getFecha() {
		return fecha;
	}

	public void setFecha(LocalDate fecha) {

		this.fecha = fecha;
	}

	public LocalTime getHora() {
		return hora;
	}

	public void setHora(LocalTime hora) {

		if (hora != null && (hora.isBefore(HORA_INICIO) || hora.isAfter(HORA_FIN))) {
			throw new IllegalArgumentException(
					String.format("La hora debe estar entre %s y %s", HORA_INICIO, HORA_FIN));
		}
		this.hora = hora;
	}

	public String getEstado() {
		return estado;
	}

	public void setEstado(String estado) {
		if (estado != null && !esEstadoValido(estado)) {
			throw new IllegalArgumentException("Estado inválido. Los estados válidos son: "
					+ String.join(", ", ESTADO_PROGRAMADA, ESTADO_ATENDIDA, ESTADO_CANCELADA, ESTADO_REPROGRAMADA));
		}
		this.estado = estado;
	}

	public String getMotivo() {
		return motivo;
	}

	public void setMotivo(String motivo) {
		if (motivo != null && motivo.trim().length() > 500) {
			throw new IllegalArgumentException("El motivo no puede exceder 500 caracteres");
		}
		this.motivo = motivo;
	}

	private boolean esEstadoValido(String estado) {
		return ESTADO_PROGRAMADA.equals(estado) || ESTADO_ATENDIDA.equals(estado) || ESTADO_CANCELADA.equals(estado)
				|| ESTADO_REPROGRAMADA.equals(estado);
	}

	public boolean estaProgramada() {
		return ESTADO_PROGRAMADA.equals(estado);
	}

	public boolean fueAtendida() {
		return ESTADO_ATENDIDA.equals(estado);
	}

	public boolean fueCancelada() {
		return ESTADO_CANCELADA.equals(estado);
	}

	public boolean fueReprogramada() {
		return ESTADO_REPROGRAMADA.equals(estado);
	}

	public boolean esHoy() {
		return fecha != null && fecha.equals(LocalDate.now());
	}

	public boolean yaPaso() {
		if (fecha == null)
			return false;
		LocalDate hoy = LocalDate.now();
		return fecha.isBefore(hoy) || (fecha.equals(hoy) && hora != null && hora.isBefore(LocalTime.now()));
	}

	public String getInfoResumida() {
		return String.format("Cita #%d - Fecha: %s %s - Estado: %s", idCita, fecha, hora, estado);
	}

	public void validar() {
		if (idPaciente <= 0) {
			throw new IllegalArgumentException("Debe seleccionar un paciente válido");
		}
		if (idMedico <= 0) {
			throw new IllegalArgumentException("Debe seleccionar un médico válido");
		}
		if (fecha == null) {
			throw new IllegalArgumentException("La fecha es obligatoria");
		}
		if (hora == null) {
			throw new IllegalArgumentException("La hora es obligatoria");
		}
		if (estado == null || estado.trim().isEmpty()) {
			throw new IllegalArgumentException("El estado es obligatorio");
		}

	}
}
