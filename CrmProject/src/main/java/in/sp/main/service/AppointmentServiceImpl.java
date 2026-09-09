package in.sp.main.service;

import in.sp.main.entity.Appointment;
import in.sp.main.repository.AppointmentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@Transactional
public class AppointmentServiceImpl implements AppointmentService {

    @Autowired
    private AppointmentRepository appointmentRepository;

    @Override
    @Transactional(readOnly = true)
    public long getTodayAppointmentsCount() {
        return appointmentRepository.countByAppointmentDate(LocalDate.now());
    }

    @Override
    @Transactional(readOnly = true)
    public long getPendingAppointmentsCount() {
        return appointmentRepository.countByStatus("PENDING");
    }

    @Override
    @Transactional(readOnly = true)
    public long getCompletedAppointmentsCount() {
        return appointmentRepository.countByStatus("COMPLETED");
    }

    @Override
    @Transactional(readOnly = true)
    public long getCancelledAppointmentsCount() {
        return appointmentRepository.countByStatus("CANCELLED");
    }

    @Override
    @Transactional(readOnly = true)
    public double getTotalRevenue() {
        Double rev = appointmentRepository.sumPaidRevenue();
        return rev != null ? rev : 0.0;
    }

    @Override
    @Transactional(readOnly = true)
    public double getPendingPaymentsTotal() {
        Double pending = appointmentRepository.sumPendingPayments();
        return pending != null ? pending : 0.0;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> getAllAppointments() {
        return appointmentRepository.findAll();
    }

    @Autowired
    private in.sp.main.repository.DoctorRepository doctorRepository;

    @Autowired
    private PaymentService paymentService;

    @Autowired
    private NotificationService notificationService;

    @Override
    public Appointment saveAppointment(Appointment appointment) {
        return appointmentRepository.save(appointment);
    }

    @Override
    public java.util.Map<String, Object> bookPatientAppointment(Appointment appointment) {
        if (appointment.getStatus() == null || appointment.getStatus().isEmpty()) {
            appointment.setStatus("PENDING_PAYMENT");
        }
        if (appointment.getPaymentStatus() == null || appointment.getPaymentStatus().isEmpty()) {
            appointment.setPaymentStatus("PENDING");
        }
        
        // Auto fetch doctor fee if not provided
        if (appointment.getFee() <= 0 && appointment.getDoctorId() > 0) {
            doctorRepository.findById(appointment.getDoctorId()).ifPresent(doc -> {
                appointment.setFee(doc.getConsultationFee());
                if (appointment.getDoctorName() == null || appointment.getDoctorName().isEmpty()) {
                    appointment.setDoctorName(doc.getName());
                }
            });
        }

        Appointment saved = appointmentRepository.save(appointment);

        // Generate Razorpay Order
        java.util.Map<String, Object> razorpayOrder = paymentService.createRazorpayOrder(saved.getId(), saved.getFee());
        saved.setRazorpayOrderId((String) razorpayOrder.get("orderId"));
        appointmentRepository.save(saved);

        // Send alert
        notificationService.sendNotification(
                "PATIENT",
                saved.getPatientId(),
                "Appointment Initiated",
                "Your appointment #" + saved.getId() + " with " + saved.getDoctorName() + " on " + saved.getAppointmentDate() + " at " + saved.getAppointmentTime() + " is pending payment.",
                "APPOINTMENT"
        );

        java.util.Map<String, Object> response = new java.util.HashMap<>();
        response.put("appointment", saved);
        response.put("razorpayOrder", razorpayOrder);
        return response;
    }

    @Override
    public Appointment confirmAppointmentPayment(int appointmentId, String paymentId, String orderId, String signature, String paymentMethod) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new in.sp.main.exception.ResourceNotFoundException("Appointment not found with ID: " + appointmentId));

        boolean isValid = paymentService.verifyPaymentSignature(orderId, paymentId, signature);
        if (!isValid) {
            throw new IllegalArgumentException("Razorpay payment verification failed: Invalid cryptographic signature.");
        }

        a.setStatus("CONFIRMED");
        a.setPaymentStatus("PAID");
        a.setRazorpayOrderId(orderId);
        a.setRazorpayPaymentId(paymentId);
        Appointment updated = appointmentRepository.save(a);

        // Record payment in DB
        paymentService.recordPayment(
                a.getId(),
                a.getPatientId(),
                a.getPatientName(),
                a.getDoctorId(),
                a.getDoctorName(),
                orderId,
                paymentId,
                signature,
                a.getFee(),
                paymentMethod
        );

        // Send confirmation to Patient (Email/SMS simulation)
        notificationService.sendNotification(
                "PATIENT",
                a.getPatientId(),
                "Appointment Confirmed!",
                "Payment of ₹" + a.getFee() + " successful (Txn: " + paymentId + "). Your appointment with " + a.getDoctorName() + " is confirmed for " + a.getAppointmentDate() + " at " + a.getAppointmentTime() + ".",
                "PAYMENT"
        );

        // Send confirmation to Doctor
        notificationService.sendNotification(
                "DOCTOR",
                a.getDoctorId(),
                "New Confirmed Appointment",
                "Patient " + a.getPatientName() + " has booked and paid for a consultation on " + a.getAppointmentDate() + " at " + a.getAppointmentTime() + ".",
                "APPOINTMENT"
        );

        return updated;
    }

    @Override
    @Transactional(readOnly = true)
    public java.util.List<String> getAvailableDoctorSlots(int doctorId, LocalDate date) {
        // Standard clinical slots
        java.util.List<String> allSlots = new java.util.ArrayList<>(java.util.Arrays.asList(
                "10:00 AM", "10:30 AM", "11:00 AM", "11:30 AM", "12:00 PM",
                "02:00 PM", "02:30 PM", "03:00 PM", "03:30 PM", "04:00 PM", "04:30 PM"
        ));

        // Get booked appointments for this doctor on that date (excluding CANCELLED / REJECTED)
        java.util.List<Appointment> booked = appointmentRepository.findByDoctorIdAndAppointmentDateAndStatusNot(doctorId, date, "CANCELLED");
        for (Appointment appt : booked) {
            if (!"REJECTED".equalsIgnoreCase(appt.getStatus())) {
                allSlots.remove(appt.getAppointmentTime());
            }
        }
        return allSlots;
    }

    @Override
    @Transactional(readOnly = true)
    public java.util.List<Appointment> getPatientAppointments(int patientId, String filter) {
        LocalDate today = LocalDate.now();
        if ("upcoming".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByPatientIdAndAppointmentDateGreaterThanEqualOrderByAppointmentDateAsc(patientId, today);
        } else if ("past".equalsIgnoreCase(filter) || "completed".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByPatientIdAndStatusOrderByAppointmentDateDesc(patientId, "COMPLETED");
        } else if ("cancelled".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByPatientIdAndStatusOrderByAppointmentDateDesc(patientId, "CANCELLED");
        }
        return appointmentRepository.findByPatientIdOrderByAppointmentDateDesc(patientId);
    }

    @Override
    public Appointment cancelAppointmentByPatient(int appointmentId, int patientId, String reason) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new in.sp.main.exception.ResourceNotFoundException("Appointment not found: " + appointmentId));
        if (a.getPatientId() != patientId) {
            throw new IllegalArgumentException("Unauthorized to cancel appointment #" + appointmentId);
        }
        a.setStatus("CANCELLED");
        Appointment updated = appointmentRepository.save(a);

        notificationService.sendNotification(
                "PATIENT",
                patientId,
                "Appointment Cancelled",
                "Your appointment #" + appointmentId + " with " + a.getDoctorName() + " has been cancelled.",
                "APPOINTMENT"
        );

        notificationService.sendNotification(
                "DOCTOR",
                a.getDoctorId(),
                "Appointment Cancelled by Patient",
                "Patient " + a.getPatientName() + " cancelled appointment #" + appointmentId + " scheduled for " + a.getAppointmentDate() + ".",
                "APPOINTMENT"
        );

        return updated;
    }
}
