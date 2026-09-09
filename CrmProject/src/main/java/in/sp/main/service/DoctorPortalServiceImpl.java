package in.sp.main.service;

import in.sp.main.entity.*;
import in.sp.main.exception.ResourceNotFoundException;
import in.sp.main.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.*;

@Service
@Transactional
public class DoctorPortalServiceImpl implements DoctorPortalService {

    @Autowired
    private DoctorRepository doctorRepository;

    @Autowired
    private AppointmentRepository appointmentRepository;

    @Autowired
    private PatRepository patRepository;

    @Autowired
    private MedicalRecordRepository medicalRecordRepository;

    @Autowired
    private PrescriptionRepository prescriptionRepository;

    @Autowired
    private MedicineRepository medicineRepository;

    @Autowired
    private NotificationService notificationService;

    @Override
    @Transactional(readOnly = true)
    public Map<String, Object> getDoctorDashboardMetrics(int doctorId) {
        LocalDate today = LocalDate.now();
        Map<String, Object> metrics = new HashMap<>();

        long todayAppts = appointmentRepository.countByDoctorIdAndAppointmentDate(doctorId, today);
        long pendingConsults = appointmentRepository.countByDoctorIdAndStatus(doctorId, "PENDING")
                             + appointmentRepository.countByDoctorIdAndStatus(doctorId, "ACCEPTED");
        long completedConsults = appointmentRepository.countByDoctorIdAndStatus(doctorId, "COMPLETED");
        
        List<Appointment> upcomingList = appointmentRepository.findUpcomingAppointmentsByDoctorId(doctorId, today);
        long upcomingAppts = upcomingList.size();

        Long totalPatients = appointmentRepository.countDistinctPatientsByDoctorId(doctorId);
        Double revenue = appointmentRepository.sumPaidRevenueByDoctorId(doctorId);

        metrics.put("todayAppointments", todayAppts);
        metrics.put("upcomingAppointments", upcomingAppts);
        metrics.put("totalPatients", totalPatients != null ? totalPatients : 0L);
        metrics.put("completedConsultations", completedConsults);
        metrics.put("pendingConsultations", pendingConsults);
        metrics.put("revenue", revenue != null ? revenue : 0.0);

        return metrics;
    }

    @Override
    @Transactional(readOnly = true)
    public Doctor getDoctorProfile(int doctorId) {
        return doctorRepository.findById(doctorId)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor not found with ID: " + doctorId));
    }

    @Override
    public Doctor updateDoctorProfile(int doctorId, Doctor updated) {
        Doctor doc = getDoctorProfile(doctorId);
        if (updated.getName() != null) doc.setName(updated.getName());
        if (updated.getProfilePicture() != null) doc.setProfilePicture(updated.getProfilePicture());
        if (updated.getSpecialization() != null) doc.setSpecialization(updated.getSpecialization());
        if (updated.getQualification() != null) doc.setQualification(updated.getQualification());
        if (updated.getDepartment() != null) doc.setDepartment(updated.getDepartment());
        if (updated.getPhoneno() != null) doc.setPhoneno(updated.getPhoneno());
        if (updated.getExperienceYears() > 0) doc.setExperienceYears(updated.getExperienceYears());
        if (updated.getAbout() != null) doc.setAbout(updated.getAbout());
        if (updated.getConsultationFee() > 0) doc.setConsultationFee(updated.getConsultationFee());
        if (updated.getHospital() != null) doc.setHospital(updated.getHospital());
        if (updated.getClinicAddress() != null) doc.setClinicAddress(updated.getClinicAddress());
        if (updated.getAvailableDays() != null) doc.setAvailableDays(updated.getAvailableDays());
        if (updated.getAvailableTime() != null) doc.setAvailableTime(updated.getAvailableTime());

        return doctorRepository.save(doc);
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appointment> getDoctorAppointments(int doctorId, String filter) {
        LocalDate today = LocalDate.now();
        if ("today".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByDoctorIdAndAppointmentDate(doctorId, today);
        } else if ("upcoming".equalsIgnoreCase(filter)) {
            return appointmentRepository.findUpcomingAppointmentsByDoctorId(doctorId, today);
        } else if ("completed".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByDoctorIdAndStatusOrderDesc(doctorId, "COMPLETED");
        } else if ("cancelled".equalsIgnoreCase(filter)) {
            return appointmentRepository.findByDoctorIdAndStatusOrderDesc(doctorId, "CANCELLED");
        }
        return appointmentRepository.findByDoctorId(doctorId);
    }

    @Override
    public Appointment acceptAppointment(int appointmentId) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new ResourceNotFoundException("Appointment not found: " + appointmentId));
        a.setStatus("ACCEPTED");
        Appointment saved = appointmentRepository.save(a);
        notificationService.sendNotification(
                "PATIENT",
                a.getPatientId(),
                "Appointment Accepted",
                "Dr. " + a.getDoctorName() + " has accepted your appointment on " + a.getAppointmentDate() + " at " + a.getAppointmentTime() + ".",
                "APPOINTMENT"
        );
        return saved;
    }

    @Override
    public Appointment rejectAppointment(int appointmentId) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new ResourceNotFoundException("Appointment not found: " + appointmentId));
        a.setStatus("REJECTED");
        Appointment saved = appointmentRepository.save(a);
        notificationService.sendNotification(
                "PATIENT",
                a.getPatientId(),
                "Appointment Rejected",
                "Unfortunately, your appointment on " + a.getAppointmentDate() + " could not be accepted by Dr. " + a.getDoctorName() + ". Please choose another slot.",
                "APPOINTMENT"
        );
        return saved;
    }

    @Override
    public Appointment completeAppointment(int appointmentId) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new ResourceNotFoundException("Appointment not found: " + appointmentId));
        a.setStatus("COMPLETED");
        a.setPaymentStatus("PAID");
        Appointment saved = appointmentRepository.save(a);
        notificationService.sendNotification(
                "PATIENT",
                a.getPatientId(),
                "Consultation Completed",
                "Your consultation with Dr. " + a.getDoctorName() + " has been completed. You can view records and prescription in your portal.",
                "APPOINTMENT"
        );
        return saved;
    }

    @Override
    public Appointment cancelAppointment(int appointmentId) {
        Appointment a = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new ResourceNotFoundException("Appointment not found: " + appointmentId));
        a.setStatus("CANCELLED");
        Appointment saved = appointmentRepository.save(a);
        notificationService.sendNotification(
                "PATIENT",
                a.getPatientId(),
                "Appointment Cancelled",
                "Your appointment on " + a.getAppointmentDate() + " with Dr. " + a.getDoctorName() + " has been cancelled.",
                "APPOINTMENT"
        );
        return saved;
    }

    @Override
    public Appointment handleAppointmentAction(int appointmentId, String action) {
        if (action == null) {
            throw new IllegalArgumentException("Action must be provided (accept, reject, complete, cancel)");
        }
        String cleanAction = action.trim().toLowerCase();
        switch (cleanAction) {
            case "accept":
                return acceptAppointment(appointmentId);
            case "reject":
                return rejectAppointment(appointmentId);
            case "complete":
                return completeAppointment(appointmentId);
            case "cancel":
                return cancelAppointment(appointmentId);
            default:
                throw new IllegalArgumentException("Unsupported appointment action: " + action + ". Supported actions: accept, reject, complete, cancel.");
        }
    }

    @Override
    @Transactional(readOnly = true)
    public List<Map<String, Object>> getDoctorPatients(int doctorId) {
        List<Appointment> appointments = appointmentRepository.findByDoctorId(doctorId);
        Map<Integer, Map<String, Object>> patientMap = new LinkedHashMap<>();

        for (Appointment a : appointments) {
            int pid = a.getPatientId();
            if (!patientMap.containsKey(pid)) {
                Map<String, Object> pInfo = new HashMap<>();
                pInfo.put("patientId", pid);
                pInfo.put("patientName", a.getPatientName());
                pInfo.put("patientAge", a.getPatientAge());
                pInfo.put("patientBloodGroup", a.getPatientBloodGroup() != null ? a.getPatientBloodGroup() : "B+");
                pInfo.put("lastVisitDate", a.getAppointmentDate().toString());
                pInfo.put("lastReason", a.getReason());
                
                // Get visit count
                List<MedicalRecord> history = medicalRecordRepository.findByPatientIdOrderByVisitDateDesc(pid);
                pInfo.put("totalVisits", history.size() + 1);
                patientMap.put(pid, pInfo);
            }
        }
        return new ArrayList<>(patientMap.values());
    }

    @Override
    @Transactional(readOnly = true)
    public List<MedicalRecord> getPatientMedicalHistory(int patientId) {
        return medicalRecordRepository.findByPatientIdOrderByVisitDateDesc(patientId);
    }

    @Override
    public MedicalRecord createMedicalRecord(MedicalRecord record) {
        if (record.getVisitDate() == null) {
            record.setVisitDate(LocalDate.now());
        }
        return medicalRecordRepository.save(record);
    }

    @Override
    public Prescription createPrescription(Prescription prescription, List<Medicine> medicines) {
        Prescription saved = prescriptionRepository.save(prescription);
        if (medicines != null) {
            for (Medicine m : medicines) {
                m.setPrescription(saved);
                medicineRepository.save(m);
            }
        }
        // Also automatically create a medical record for this consultation
        MedicalRecord record = new MedicalRecord(
                saved.getAppointmentId(),
                saved.getDoctorId(),
                saved.getDoctorName(),
                saved.getPatientId(),
                saved.getPatientName(),
                LocalDate.now(),
                saved.getDiagnosis(),
                "Consultation & Prescription Issued",
                saved.getInstructions(),
                "Prescription Recorded",
                LocalDate.now().plusDays(5)
        );
        medicalRecordRepository.save(record);

        // Mark appointment as COMPLETED
        if (saved.getAppointmentId() > 0) {
            appointmentRepository.findById(saved.getAppointmentId()).ifPresent(a -> {
                a.setStatus("COMPLETED");
                a.setPaymentStatus("PAID");
                appointmentRepository.save(a);
            });
        }

        // Send alert to patient
        notificationService.sendNotification(
                "PATIENT",
                saved.getPatientId(),
                "Prescription Issued",
                "Dr. " + saved.getDoctorName() + " has issued a prescription for your consultation (" + saved.getDiagnosis() + "). You can download it from your portal.",
                "PRESCRIPTION"
        );

        return saved;
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Prescription> getPrescriptionByAppointment(int appointmentId) {
        return prescriptionRepository.findByAppointmentId(appointmentId);
    }
}
