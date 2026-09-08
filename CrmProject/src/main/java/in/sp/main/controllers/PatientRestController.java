package in.sp.main.controllers;

import in.sp.main.dto.ApiResponse;
import in.sp.main.dto.LoginRequest;
import in.sp.main.dto.PatientDto;
import in.sp.main.entity.Patients;
import in.sp.main.service.PatService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api")
@CrossOrigin(origins = "*") // Allows API consumption from frontend applications
public class PatientRestController {

    @Autowired
    private PatService patService;

    // GET /api/patients - List or Search
    @GetMapping("/patients")
    public ResponseEntity<ApiResponse<List<PatientDto>>> getAllPatients(@RequestParam(value = "search", required = false) String search) {
        List<Patients> patients = (search != null) ? patService.searchPatients(search) : patService.getAllPatients();
        List<PatientDto> dtoList = patients.stream().map(PatientDto::fromEntity).collect(Collectors.toList());
        return ResponseEntity.ok(ApiResponse.ok("Patients fetched successfully", dtoList));
    }

    // GET /api/patients/{id}
    @GetMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<PatientDto>> getPatientById(@PathVariable int id) {
        return patService.getPatientById(id)
                .map(p -> ResponseEntity.ok(ApiResponse.ok("Patient found", PatientDto.fromEntity(p))))
                .orElse(ResponseEntity.status(HttpStatus.NOT_FOUND).body(ApiResponse.error("Patient not found with id: " + id)));
    }

    // POST /api/patients - Create New Patient
    @PostMapping("/patients")
    public ResponseEntity<ApiResponse<PatientDto>> createPatient(@RequestBody Patients patient) {
        try {
            Patients saved = patService.registerPatient(patient);
            return ResponseEntity.status(HttpStatus.CREATED)
                    .body(ApiResponse.ok("Patient registered successfully", PatientDto.fromEntity(saved)));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(ApiResponse.error(ex.getMessage()));
        }
    }

    // PUT /api/patients/{id} - Update Existing Patient
    @PutMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<PatientDto>> updatePatient(@PathVariable int id, @RequestBody Patients patient) {
        Patients updated = patService.updatePatient(id, patient);
        return ResponseEntity.ok(ApiResponse.ok("Patient updated successfully", PatientDto.fromEntity(updated)));
    }

    // DELETE /api/patients/{id}
    @DeleteMapping("/patients/{id}")
    public ResponseEntity<ApiResponse<Void>> deletePatient(@PathVariable int id) {
        patService.deletePatient(id);
        return ResponseEntity.ok(ApiResponse.ok("Patient deleted successfully with ID: " + id, null));
    }

    // POST /api/auth/login - JSON Login endpoint
    @PostMapping("/auth/login")
    public ResponseEntity<ApiResponse<PatientDto>> apiLogin(@RequestBody LoginRequest loginRequest) {
        Patients user = patService.loginUser(loginRequest.getEmail(), loginRequest.getPassword());
        if (user != null) {
            return ResponseEntity.ok(ApiResponse.ok("Login successful", PatientDto.fromEntity(user)));
        }
        return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(ApiResponse.error("Invalid email or password"));
    }

    // GET /api/admin/stats - Quick Statistics
    @GetMapping("/admin/stats")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getAdminStats() {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalPatients", patService.getTotalPatientCount());
        stats.put("hospitalOccupancy", "84%");
        stats.put("doctorsOnDuty", 42);
        stats.put("pendingLabs", 19);
        return ResponseEntity.ok(ApiResponse.ok("Admin stats loaded", stats));
    }
}

