package in.sp.main.controllers;

import in.sp.main.dto.ApiResponse;
import in.sp.main.entity.Doctor;
import in.sp.main.entity.Patients;
import in.sp.main.repository.AppointmentRepository;
import in.sp.main.repository.DoctorRepository;
import in.sp.main.repository.PatRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
@CrossOrigin(origins = "*")
public class AdminRestController {

    @Autowired
    private PatRepository patRepository;//for patients

    @Autowired
    private DoctorRepository doctorRepository;//for doctors

    @Autowired
    private AppointmentRepository appointmentRepository;

    // 1. DASHBOARD 8 KPI METRICS
    @GetMapping("/metrics")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getAdminMetrics() {
        Map<String, Object> metrics = new HashMap<>();

        // Patient & Doctor counts
        long totalPatients = patRepository.count();
        long totalDoctors = doctorRepository.count();

        // Appointment status metrics
        long todayAppts = appointmentRepository.countByAppointmentDate(LocalDate.now());
        long pendingAppts = appointmentRepository.countByStatus("PENDING");
        long completedAppts = appointmentRepository.countByStatus("COMPLETED");
        long cancelledAppts = appointmentRepository.countByStatus("CANCELLED");

        // Financial metrics
        Double totalRev = appointmentRepository.sumPaidRevenue();
        Double pendingPay = appointmentRepository.sumPendingPayments();

        metrics.put("totalPatients", totalPatients);
        metrics.put("totalDoctors", totalDoctors);
        metrics.put("todayAppointments", todayAppts);
        metrics.put("pendingAppointments", pendingAppts);
        metrics.put("completedAppointments", completedAppts);
        metrics.put("cancelledAppointments", cancelledAppts);
        metrics.put("totalRevenue", totalRev != null ? totalRev : 0.0);
        metrics.put("pendingPayments", pendingPay != null ? pendingPay : 0.0);

        return ResponseEntity.ok(ApiResponse.ok("Metrics loaded successfully", metrics));
    }

    // 2. PATIENT MANAGEMENT APIS
    // List & Search Patients
    @GetMapping("/patients")
    public ResponseEntity<ApiResponse<List<Patients>>> getPatients(@RequestParam(value = "search", required = false) String search) {
        List<Patients> list = (search != null && !search.trim().isEmpty())
                ? patRepository.searchPatients(search.trim())
                : patRepository.findAll();
        return ResponseEntity.ok(ApiResponse.ok("Patients fetched", list));
    }

    // View Patient Details
    @GetMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<Patients>> getPatientById(@PathVariable int id) {
        return patRepository.findById(id)
                .map(p -> ResponseEntity.ok(ApiResponse.ok("Found", p)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Patient not found")));
    }

    // Create Patient
    @PostMapping("/patients")
    public ResponseEntity<ApiResponse<Patients>> createPatient(@RequestBody Patients patient) {
        if (patRepository.existsByEmail(patient.getEmail())) {
            return ResponseEntity.badRequest().body(ApiResponse.error("Email is already registered"));
        }
        if (patient.getStatus() == null || patient.getStatus().isEmpty()) {
            patient.setStatus("Active");
        }
        Patients saved = patRepository.save(patient);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.ok("Patient created", saved));
    }

    // Update Patient
    @PutMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<Patients>> updatePatient(@PathVariable int id, @RequestBody Patients updated) {
        return patRepository.findById(id).map(patient -> {
            patient.setName(updated.getName());
            patient.setDisease(updated.getDisease());
            patient.setPhoneno(updated.getPhoneno());
            if (updated.getGender() != null) patient.setGender(updated.getGender());
            if (updated.getAge() != null) patient.setAge(updated.getAge());
            if (updated.getStatus() != null) patient.setStatus(updated.getStatus());
            patRepository.save(patient);
            return ResponseEntity.ok(ApiResponse.ok("Patient updated successfully", patient));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Patient not found")));
    }

    // Deactivate / Activate Patient
    @PatchMapping("/patients/{id}/toggle-status")
    public ResponseEntity<ApiResponse<Patients>> togglePatientStatus(@PathVariable int id) {
        return patRepository.findById(id).map(patient -> {
            String current = patient.getStatus();
            patient.setStatus("Active".equalsIgnoreCase(current) ? "Inactive" : "Active");
            patRepository.save(patient);
            return ResponseEntity.ok(ApiResponse.ok("Patient status changed to " + patient.getStatus(), patient));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Patient not found")));
    }

    // Delete Patient
    @DeleteMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<Void>> deletePatient(@PathVariable int id) {
        if (!patRepository.existsById(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Patient not found"));
        }
        patRepository.deleteById(id);
        return ResponseEntity.ok(ApiResponse.ok("Patient deleted successfully", null));
    }

    // 3. DOCTOR MANAGEMENT APIS
    // List & Search Doctors
    @GetMapping("/doctors")
    public ResponseEntity<ApiResponse<List<Doctor>>> getDoctors(
            @RequestParam(value = "search", required = false) String search,
            @RequestParam(value = "status", required = false) String status) {
        List<Doctor> list;
        if (search != null && !search.trim().isEmpty()) {
            list = doctorRepository.searchDoctors(search.trim());
        } else if (status != null && !status.trim().isEmpty()) {
            list = doctorRepository.findByStatus(status.trim().toUpperCase());
        } else {
            list = doctorRepository.findAll();
        }
        return ResponseEntity.ok(ApiResponse.ok("Doctors fetched", list));
    }

    // View Doctor Details
    @GetMapping("/doctors/{id}")
    public ResponseEntity<ApiResponse<Doctor>> getDoctorById(@PathVariable int id) {
        return doctorRepository.findById(id)
                .map(d -> ResponseEntity.ok(ApiResponse.ok("Found", d)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found")));
    }

    // Create Doctor
    @PostMapping("/doctors")
    public ResponseEntity<ApiResponse<Doctor>> createDoctor(@RequestBody Doctor doctor) {
        if (doctorRepository.existsByEmail(doctor.getEmail())) {
            return ResponseEntity.badRequest().body(ApiResponse.error("Doctor email already exists"));
        }
        if (doctor.getStatus() == null || doctor.getStatus().isEmpty()) {
            doctor.setStatus("PENDING");
        }
        Doctor saved = doctorRepository.save(doctor);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.ok("Doctor registered", saved));
    }

    // Update Doctor
    @PutMapping("/doctors/{id}")
    public ResponseEntity<ApiResponse<Doctor>> updateDoctor(@PathVariable int id, @RequestBody Doctor updated) {
        return doctorRepository.findById(id).map(doctor -> {
            doctor.setName(updated.getName());
            doctor.setSpecialization(updated.getSpecialization());
            doctor.setDepartment(updated.getDepartment());
            doctor.setPhoneno(updated.getPhoneno());
            doctor.setLicenseNumber(updated.getLicenseNumber());
            doctor.setExperienceYears(updated.getExperienceYears());
            doctor.setConsultationFee(updated.getConsultationFee());
            doctorRepository.save(doctor);
            return ResponseEntity.ok(ApiResponse.ok("Doctor updated successfully", doctor));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found")));
    }

    // Approve Doctor
    @PatchMapping("/doctors/{id}/approve")
    public ResponseEntity<ApiResponse<Doctor>> approveDoctor(@PathVariable int id) {
        return doctorRepository.findById(id).map(doctor -> {
            doctor.setStatus("APPROVED");
            doctorRepository.save(doctor);
            return ResponseEntity.ok(ApiResponse.ok("Doctor approved", doctor));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found")));
    }

    // Reject Doctor
    @PatchMapping("/doctors/{id}/reject")
    public ResponseEntity<ApiResponse<Doctor>> rejectDoctor(@PathVariable int id) {
        return doctorRepository.findById(id).map(doctor -> {
            doctor.setStatus("REJECTED");
            doctorRepository.save(doctor);
            return ResponseEntity.ok(ApiResponse.ok("Doctor rejected", doctor));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found")));
    }

    // Deactivate / Activate Doctor
    @PatchMapping("/doctors/{id}/toggle-status")
    public ResponseEntity<ApiResponse<Doctor>> toggleDoctorStatus(@PathVariable int id) {
        return doctorRepository.findById(id).map(doctor -> {
            String current = doctor.getStatus();
            doctor.setStatus("INACTIVE".equalsIgnoreCase(current) ? "APPROVED" : "INACTIVE");
            doctorRepository.save(doctor);
            return ResponseEntity.ok(ApiResponse.ok("Doctor status set to " + doctor.getStatus(), doctor));
        }).orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found")));
    }

    // Delete Doctor
    @DeleteMapping("/doctors/{id}")
    public ResponseEntity<ApiResponse<Void>> deleteDoctor(@PathVariable int id) {
        if (!doctorRepository.existsById(id)) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Doctor not found"));
        }
        doctorRepository.deleteById(id);
        return ResponseEntity.ok(ApiResponse.ok("Doctor deleted successfully", null));
    }
}
