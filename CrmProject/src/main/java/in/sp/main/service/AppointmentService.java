package in.sp.main.service;

import in.sp.main.entity.Appointment;
import java.util.List;

public interface AppointmentService {

    long getTodayAppointmentsCount();

    long getPendingAppointmentsCount();

    long getCompletedAppointmentsCount();

    long getCancelledAppointmentsCount();

    double getTotalRevenue();

    double getPendingPaymentsTotal();

    List<Appointment> getAllAppointments();

    Appointment saveAppointment(Appointment appointment);

    java.util.Map<String, Object> bookPatientAppointment(Appointment appointment);

    Appointment confirmAppointmentPayment(int appointmentId, String paymentId, String orderId, String signature, String paymentMethod);

    java.util.List<String> getAvailableDoctorSlots(int doctorId, java.time.LocalDate date);

    java.util.List<Appointment> getPatientAppointments(int patientId, String filter);

    Appointment cancelAppointmentByPatient(int appointmentId, int patientId, String reason);
}
