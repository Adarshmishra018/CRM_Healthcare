package in.sp.main.controllers;

import in.sp.main.dto.ApiResponse;
import in.sp.main.entity.Appointment;
import in.sp.main.entity.Doctor;
import in.sp.main.entity.MedicalRecord;
import in.sp.main.entity.Medicine;
import in.sp.main.entity.Prescription;
import in.sp.main.service.DoctorPortalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/doctor")
@CrossOrigin(origins = "*")
public class DoctorRestController {

    @Autowired
    private DoctorPortalService doctorPortalService;

    // 1. DASHBOARD 6 KPI METRICS: GET /api/doctor/{id}/metrics
    @GetMapping("/{id}/metrics")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getDoctorMetrics(@PathVariable("id") int doctorId) {
        Map<String, Object> metrics = doctorPortalService.getDoctorDashboardMetrics(doctorId);
        return ResponseEntity.ok(ApiResponse.ok("Doctor metrics loaded", metrics));
    }

    // 2. DOCTOR PROFILE & AVAILABILITY: GET /api/doctor/{id}/profile & PUT /api/doctor/{id}/profile
    @GetMapping("/{id}/profile")
    public ResponseEntity<ApiResponse<Doctor>> getDoctorProfile(@PathVariable("id") int doctorId) {
        Doctor doc = doctorPortalService.getDoctorProfile(doctorId);
        return ResponseEntity.ok(ApiResponse.ok("Profile loaded", doc));
    }

    @PutMapping("/{id}/profile")
    public ResponseEntity<ApiResponse<Doctor>> updateDoctorProfile(@PathVariable("id") int doctorId, @RequestBody Doctor updated) {
        Doctor doc = doctorPortalService.updateDoctorProfile(doctorId, updated);
        return ResponseEntity.ok(ApiResponse.ok("Profile updated successfully", doc));
    }

    // 3. DOCTOR APPOINTMENTS: GET /api/doctor/{id}/appointments
    @GetMapping("/{id}/appointments")
    public ResponseEntity<ApiResponse<List<Appointment>>> getAppointments(
            @PathVariable("id") int doctorId,
            @RequestParam(value = "filter", defaultValue = "all") String filter) {
        List<Appointment> list = doctorPortalService.getDoctorAppointments(doctorId, filter);
        return ResponseEntity.ok(ApiResponse.ok("Appointments loaded", list));
    }

    // 4. UNIFIED APPOINTMENT ACTION: PATCH /api/doctor/appointments/{id}/action: Accept, Reject, Complete, Cancel
    @PatchMapping("/appointments/{id}/action")
    public ResponseEntity<ApiResponse<Appointment>> handleAppointmentAction(
            @PathVariable("id") int appointmentId,
            @RequestParam(value = "action", required = false) String queryAction,
            @RequestBody(required = false) Map<String, String> body) {
        String action = queryAction;
        if ((action == null || action.trim().isEmpty()) && body != null) {
            action = body.get("action");
        }
        if (action == null || action.trim().isEmpty()) {
            return ResponseEntity.badRequest().body(ApiResponse.error("Action parameter required: accept, reject, complete, or cancel"));
        }
        Appointment a = doctorPortalService.handleAppointmentAction(appointmentId, action);
        return ResponseEntity.ok(ApiResponse.ok("Appointment status updated via " + action, a));
    }

    // Explicit individual endpoints for flexibility
    @PatchMapping("/appointments/{id}/accept")
    public ResponseEntity<ApiResponse<Appointment>> acceptAppointment(@PathVariable("id") int id) {
        Appointment a = doctorPortalService.acceptAppointment(id);
        return ResponseEntity.ok(ApiResponse.ok("Appointment accepted", a));
    }

    @PatchMapping("/appointments/{id}/reject")
    public ResponseEntity<ApiResponse<Appointment>> rejectAppointment(@PathVariable("id") int id) {
        Appointment a = doctorPortalService.rejectAppointment(id);
        return ResponseEntity.ok(ApiResponse.ok("Appointment rejected", a));
    }

    @PatchMapping("/appointments/{id}/complete")
    public ResponseEntity<ApiResponse<Appointment>> completeAppointment(@PathVariable("id") int id) {
        Appointment a = doctorPortalService.completeAppointment(id);
        return ResponseEntity.ok(ApiResponse.ok("Appointment completed", a));
    }

    @PatchMapping("/appointments/{id}/cancel")
    public ResponseEntity<ApiResponse<Appointment>> cancelAppointment(@PathVariable("id") int id) {
        Appointment a = doctorPortalService.cancelAppointment(id);
        return ResponseEntity.ok(ApiResponse.ok("Appointment cancelled", a));
    }

    // 5. DOCTOR PATIENT MANAGEMENT: GET /api/doctor/{id}/patients
    @GetMapping("/{id}/patients")
    public ResponseEntity<ApiResponse<List<Map<String, Object>>>> getDoctorPatients(@PathVariable("id") int doctorId) {
        List<Map<String, Object>> patients = doctorPortalService.getDoctorPatients(doctorId);
        return ResponseEntity.ok(ApiResponse.ok("Patients loaded", patients));
    }

    // 6. PATIENT TIMELINE: GET /api/doctor/patients/{id}/history
    @GetMapping("/patients/{id}/history")
    public ResponseEntity<ApiResponse<List<MedicalRecord>>> getPatientHistory(@PathVariable("id") int patientId) {
        List<MedicalRecord> history = doctorPortalService.getPatientMedicalHistory(patientId);
        return ResponseEntity.ok(ApiResponse.ok("Medical history loaded", history));
    }

    // 7. MEDICAL RECORDS: POST /api/doctor/medical-records
    @PostMapping("/medical-records")
    public ResponseEntity<ApiResponse<MedicalRecord>> createMedicalRecord(@RequestBody MedicalRecord record) {
        MedicalRecord created = doctorPortalService.createMedicalRecord(record);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.ok("Medical record created", created));
    }

    // 8. PRESCRIPTION GENERATION: POST /api/doctor/prescriptions
    public static class PrescriptionRequest {
        public Prescription prescription;
        public List<Medicine> medicines;
    }

    @PostMapping("/prescriptions")
    public ResponseEntity<ApiResponse<Prescription>> createPrescription(@RequestBody PrescriptionRequest request) {
        if (request == null || request.prescription == null) {
            return ResponseEntity.badRequest().body(ApiResponse.error("Prescription data is required"));
        }
        Prescription p = doctorPortalService.createPrescription(request.prescription, request.medicines);
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.ok("Prescription generated successfully", p));
    }

    @GetMapping("/prescriptions/appointment/{appointmentId}")
    public ResponseEntity<ApiResponse<Prescription>> getPrescriptionByAppointment(@PathVariable("appointmentId") int appointmentId) {
        return doctorPortalService.getPrescriptionByAppointment(appointmentId)
                .map(p -> ResponseEntity.ok(ApiResponse.ok("Prescription found", p)))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("No prescription found for this appointment")));
    }
}
