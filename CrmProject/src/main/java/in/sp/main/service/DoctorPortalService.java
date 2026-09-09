package in.sp.main.service;

import in.sp.main.entity.Appointment;
import in.sp.main.entity.Doctor;
import in.sp.main.entity.MedicalRecord;
import in.sp.main.entity.Medicine;
import in.sp.main.entity.Prescription;

import java.util.List;
import java.util.Map;
import java.util.Optional;

public interface DoctorPortalService {

    Map<String, Object> getDoctorDashboardMetrics(int doctorId);

    Doctor getDoctorProfile(int doctorId);

    Doctor updateDoctorProfile(int doctorId, Doctor updatedProfile);

    List<Appointment> getDoctorAppointments(int doctorId, String filter);

    Appointment acceptAppointment(int appointmentId);

    Appointment rejectAppointment(int appointmentId);

    Appointment completeAppointment(int appointmentId);

    Appointment cancelAppointment(int appointmentId);

    Appointment handleAppointmentAction(int appointmentId, String action);

    List<Map<String, Object>> getDoctorPatients(int doctorId);

    List<MedicalRecord> getPatientMedicalHistory(int patientId);

    MedicalRecord createMedicalRecord(MedicalRecord record);

    Prescription createPrescription(Prescription prescription, List<Medicine> medicines);

    Optional<Prescription> getPrescriptionByAppointment(int appointmentId);
}
