package in.sp.main.service;

import in.sp.main.entity.Doctor;
import in.sp.main.exception.ResourceNotFoundException;
import in.sp.main.repository.DoctorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class DoctorServiceImpl implements DoctorService {

    @Autowired
    private DoctorRepository doctorRepository;

    @Override
    @Transactional(readOnly = true)
    public List<Doctor> getAllDoctors() {
        return doctorRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Doctor> getDoctorById(int id) {
        return doctorRepository.findById(id);
    }

    @Override
    public Doctor saveDoctor(Doctor doctor) {
        if (doctorRepository.existsByEmail(doctor.getEmail())) {
            throw new IllegalArgumentException("Doctor email " + doctor.getEmail() + " is already registered.");
        }
        if (doctor.getStatus() == null || doctor.getStatus().isEmpty()) {
            doctor.setStatus("PENDING");
        }
        return doctorRepository.save(doctor);
    }

    @Override
    public Doctor updateDoctor(int id, Doctor updatedDoctor) {
        Doctor existing = doctorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor with ID " + id + " not found"));

        existing.setName(updatedDoctor.getName());
        existing.setSpecialization(updatedDoctor.getSpecialization());
        existing.setDepartment(updatedDoctor.getDepartment());
        existing.setPhoneno(updatedDoctor.getPhoneno());
        existing.setLicenseNumber(updatedDoctor.getLicenseNumber());
        existing.setExperienceYears(updatedDoctor.getExperienceYears());
        existing.setConsultationFee(updatedDoctor.getConsultationFee());
        if (updatedDoctor.getStatus() != null) {
            existing.setStatus(updatedDoctor.getStatus());
        }
        return doctorRepository.save(existing);
    }

    @Override
    public Doctor approveDoctor(int id) {
        Doctor doctor = doctorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor with ID " + id + " not found"));
        doctor.setStatus("APPROVED");
        return doctorRepository.save(doctor);
    }

    @Override
    public Doctor rejectDoctor(int id) {
        Doctor doctor = doctorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor with ID " + id + " not found"));
        doctor.setStatus("REJECTED");
        return doctorRepository.save(doctor);
    }

    @Override
    public Doctor toggleDoctorStatus(int id) {
        Doctor doctor = doctorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Doctor with ID " + id + " not found"));
        String current = doctor.getStatus();
        doctor.setStatus("INACTIVE".equalsIgnoreCase(current) ? "APPROVED" : "INACTIVE");
        return doctorRepository.save(doctor);
    }

    @Override
    public boolean deleteDoctor(int id) {
        if (!doctorRepository.existsById(id)) {
            throw new ResourceNotFoundException("Doctor with ID " + id + " not found");
        }
        doctorRepository.deleteById(id);
        return true;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Doctor> searchDoctors(String query) {
        if (query == null || query.trim().isEmpty()) {
            return doctorRepository.findAll();
        }
        return doctorRepository.searchDoctors(query.trim());
    }

    @Override
    @Transactional(readOnly = true)
    public List<Doctor> getDoctorsByStatus(String status) {
        if (status == null || status.trim().isEmpty()) {
            return doctorRepository.findAll();
        }
        return doctorRepository.findByStatus(status.trim().toUpperCase());
    }

    @Override
    @Transactional(readOnly = true)
    public long countTotalDoctors() {
        return doctorRepository.count();
    }
}
