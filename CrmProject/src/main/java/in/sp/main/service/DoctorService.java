package in.sp.main.service;

import in.sp.main.entity.Doctor;
import java.util.List;
import java.util.Optional;

public interface DoctorService {

    List<Doctor> getAllDoctors();

    Optional<Doctor> getDoctorById(int id);

    Doctor saveDoctor(Doctor doctor);

    Doctor updateDoctor(int id, Doctor updatedDoctor);

    Doctor approveDoctor(int id);

    Doctor rejectDoctor(int id);

    Doctor toggleDoctorStatus(int id);

    boolean deleteDoctor(int id);

    List<Doctor> searchDoctors(String query);

    List<Doctor> getDoctorsByStatus(String status);

    long countTotalDoctors();
}
